-- Migrazione 0001: schema dedicato per il versioning e i diff sugli atti normativi.
-- Idempotente, compatibile con Postgres 15+ e Supabase.
--
-- Caricamento consigliato da SQLite: creare le tabelle, caricare con COPY (non via API REST),
-- poi creare indici e vincoli FK (sezione finale), quindi ANALYZE.

create schema if not exists law_versioning;

-- 1. Anagrafica atti normativi tracciati
create table if not exists law_versioning.law_acts (
  codice text primary key,
  urn text not null default '',
  eli text not null default '',
  frbr_uri text not null default '',
  tipo text not null default '',
  data_atto date,
  gu_date date,
  titolo text not null default '',
  -- ok | partial (versione intermedia illeggibile) | stale_current (ultima versione illeggibile:
  -- law_current_nodes NON e il testo vigente, la UI deve avvisare) | unparsed (solo metadati)
  parse_status text not null default 'ok'
    check (parse_status in ('ok', 'partial', 'stale_current', 'unparsed')),
  failed_versions integer not null default 0,
  -- '' = non risulta abrogato | testo = lo dice l'ultima versione | elenco = elenco atti abrogati di
  -- Normattiva: law_current_nodes puo contenere il testo di prima, la UI deve scrivere "abrogato"
  repealed_by text not null default '' check (repealed_by in ('', 'testo', 'elenco')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 2. Versioni deduplicate di ciascun atto (ORIGINALE + VIGENZA cronologiche)
create table if not exists law_versioning.law_versions (
  id bigint generated always as identity primary key,
  act_codice text not null references law_versioning.law_acts(codice) on delete cascade,
  tag text not null,
  is_original boolean not null default false,
  vigenza_date date,
  version_seq integer not null,
  xml_sha256 text not null,
  node_count integer not null default 0,
  event_count integer not null default 0,
  -- impronta della sequenza ordinata (node_key, node_hash): verifica la ricostruzione storica
  tree_digest text not null default '',
  recovered boolean not null default false,
  created_at timestamptz not null default now(),
  unique (act_codice, tag),
  unique (act_codice, version_seq),
  unique (act_codice, id)
);

-- 3. Nodi normativi content-addressed (titoli e capi, articoli, commi, lettere, allegati)
-- L'hash ignora gli spazi: testi che differiscono solo per spaziatura condividono la riga.
create table if not exists law_versioning.law_nodes (
  node_hash text primary key,
  node_type text not null check (
    node_type in ('article', 'paragraph', 'point', 'attachment_doc', 'attachment_paragraph', 'division')
  ),
  num text not null default '',
  heading text not null default '',
  text_body text not null,
  char_len integer not null default 0
);

alter table law_versioning.law_nodes alter column text_body set compression lz4;

-- 4. Albero dei nodi della versione corrente (piu recente) di ciascun atto
-- Le vigenze storiche si ricostruiscono a ritroso con law_node_diffs (posizioni e prev_key).
-- Testo dell'ultima versione nota. Se la sua vigenza_date e futura non e il testo in vigore oggi: la UI deve
-- scrivere "in vigore dal ..." e ricostruire la versione precedente dai diff.
create table if not exists law_versioning.law_current_nodes (
  act_codice text not null references law_versioning.law_acts(codice) on delete cascade,
  version_id bigint not null,
  node_key text not null,
  node_hash text not null references law_versioning.law_nodes(node_hash),
  eid text not null default '',
  position integer not null,
  primary key (act_codice, node_key),
  foreign key (act_codice, version_id)
    references law_versioning.law_versions(act_codice, id) on delete cascade
);

-- 5. Commit cronologici (timeline stile GitHub per ogni atto)
create table if not exists law_versioning.law_commits (
  id bigint generated always as identity primary key,
  commit_hash text not null unique,
  act_codice text not null references law_versioning.law_acts(codice) on delete cascade,
  version_id bigint not null unique,
  parent_commit_id bigint unique references law_versioning.law_commits(id) on delete set null,
  commit_type text not null check (commit_type in ('initial', 'modification', 'repeal', 'metadata_only')),
  -- vigenza_date: data della versione Normattiva. La UI mostra effective_date secondo date_precision:
  -- vigenza = "in vigore dal"; gazzetta = "pubblicata il" (vigenza_date e solo la data del download);
  -- snapshot = "entro il" (data della modifica sconosciuta).
  vigenza_date date,
  effective_date date,
  date_precision text not null default 'vigenza' check (date_precision in ('vigenza', 'gazzetta', 'snapshot')),
  summary text not null,
  nodes_added integer not null default 0,
  nodes_modified integer not null default 0,
  nodes_removed integer not null default 0,
  created_at timestamptz not null default now(),
  foreign key (act_codice, version_id)
    references law_versioning.law_versions(act_codice, id) on delete cascade
);

create index if not exists law_commits_timeline_idx
  on law_versioning.law_commits (act_codice, vigenza_date desc, id desc);

create index if not exists law_commits_effective_idx
  on law_versioning.law_commits (act_codice, effective_date desc, id desc);

-- 6. Diff granulari per nodo e parola per parola (jsonb compatto)
create table if not exists law_versioning.law_node_diffs (
  id bigint generated always as identity primary key,
  commit_id bigint not null references law_versioning.law_commits(id) on delete cascade,
  act_codice text not null,
  node_key text not null,
  eid text not null default '',
  node_type text not null,
  change_type text not null check (change_type in ('added', 'modified', 'repealed', 'removed', 'moved')),
  old_node_hash text references law_versioning.law_nodes(node_hash),
  new_node_hash text references law_versioning.law_nodes(node_hash),
  word_diff jsonb,
  -- variazioni di num, rubrica e tipo: {"num": [old, new], "heading": [old, new], "node_type": [old, new]}
  -- 'moved': nodo che cambia posizione relativa (serve a ricostruire l'ordine delle versioni storiche)
  meta_diff jsonb,
  words_added integer not null default 0,
  words_deleted integer not null default 0,
  old_position integer,
  new_position integer,
  prev_key text,
  check ((change_type = 'added') = (old_node_hash is null)),
  check ((change_type = 'removed') = (new_node_hash is null))
);

create index if not exists law_node_diffs_commit_idx
  on law_versioning.law_node_diffs (commit_id, change_type);

-- Storia di un singolo articolo/comma: la query principale della UI
create index if not exists law_node_diffs_node_history_idx
  on law_versioning.law_node_diffs (act_codice, node_key, commit_id);

-- 7. Collegamento commit -> atti modificanti (alimenta la vista inversa)
create table if not exists law_versioning.law_commit_sources (
  id bigint generated always as identity primary key,
  commit_id bigint not null references law_versioning.law_commits(id) on delete cascade,
  source_urn text not null,
  source_codice text,
  source_label text not null,
  event_date date,
  match_method text not null check (
    match_method in ('lifecycle_delta', 'lifecycle_date', 'textual_mod')
  ),
  confidence text not null default 'medium' check (confidence in ('high', 'medium', 'low')),
  unique (commit_id, source_urn)
);

create index if not exists law_commit_sources_urn_idx
  on law_versioning.law_commit_sources (source_urn, event_date desc);

create index if not exists law_commit_sources_codice_idx
  on law_versioning.law_commit_sources (source_codice, event_date desc)
  where source_codice is not null;

-- 8. Ricerca per titolo
create extension if not exists pg_trgm;

create index if not exists law_acts_titolo_trgm_idx
  on law_versioning.law_acts using gin (titolo gin_trgm_ops);

-- 9. Accesso da Supabase: sola lettura per anon/authenticated, scrittura solo service_role.
-- Lo schema va aggiunto agli "Exposed schemas" dell'API solo se la UI lo legge via PostgREST.
grant usage on schema law_versioning to anon, authenticated;
grant select on all tables in schema law_versioning to anon, authenticated;

do $$
declare
  t text;
begin
  foreach t in array array[
    'law_acts', 'law_versions', 'law_nodes', 'law_current_nodes',
    'law_commits', 'law_node_diffs', 'law_commit_sources'
  ] loop
    execute format('alter table law_versioning.%I enable row level security', t);
    if not exists (
      select 1 from pg_policies
      where schemaname = 'law_versioning' and tablename = t and policyname = t || '_public_read'
    ) then
      execute format(
        'create policy %I on law_versioning.%I for select to anon, authenticated using (true)',
        t || '_public_read', t
      );
    end if;
  end loop;
end
$$;
