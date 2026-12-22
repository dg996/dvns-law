-- Migrazione 0001: schema dedicato per il versioning e i diff sugli atti normativi.
-- Idempotente, compatibile con Postgres 15+ e Supabase.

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
  created_at timestamptz not null default now(),
  unique (act_codice, tag)
);

create index if not exists law_versions_act_seq_idx
  on law_versioning.law_versions (act_codice, version_seq);

create index if not exists law_versions_act_vigenza_idx
  on law_versioning.law_versions (act_codice, vigenza_date desc);

-- 3. Nodi normativi content-addressed (articoli, commi, lettere, allegati)
-- I nodi invariati tra piu versioni condividono lo stesso node_hash.
create table if not exists law_versioning.law_nodes (
  node_hash text primary key,
  node_type text not null check (
    node_type in ('article', 'paragraph', 'point', 'attachment_doc', 'attachment_paragraph')
  ),
  num text not null default '',
  heading text not null default '',
  text_body text not null,
  char_len integer not null default 0
);

-- 4. Albero dei nodi appartenenti alla versione corrente (piu recente) di ciascun atto
-- Le vigenze storiche sono ricostruibili a ritroso tramite law_commits e law_node_diffs.
create table if not exists law_versioning.law_current_nodes (
  act_codice text not null references law_versioning.law_acts(codice) on delete cascade,
  version_id bigint not null references law_versioning.law_versions(id) on delete cascade,
  node_key text not null,
  node_hash text not null references law_versioning.law_nodes(node_hash),
  eid text not null default '',
  position integer not null,
  primary key (act_codice, node_key)
);

create index if not exists law_current_nodes_node_hash_idx
  on law_versioning.law_current_nodes (node_hash);

create index if not exists law_current_nodes_version_id_idx
  on law_versioning.law_current_nodes (version_id);

-- 5. Commit cronologici (timeline stile GitHub per ogni atto)
create table if not exists law_versioning.law_commits (
  id bigint generated always as identity primary key,
  commit_hash text not null unique,
  act_codice text not null references law_versioning.law_acts(codice) on delete cascade,
  version_id bigint not null references law_versioning.law_versions(id) on delete cascade,
  parent_commit_id bigint references law_versioning.law_commits(id) on delete set null,
  commit_type text not null check (commit_type in ('initial', 'modification', 'metadata_only')),
  vigenza_date date,
  summary text not null,
  nodes_added integer not null default 0,
  nodes_modified integer not null default 0,
  nodes_removed integer not null default 0,
  created_at timestamptz not null default now()
);

create index if not exists law_commits_timeline_idx
  on law_versioning.law_commits (act_codice, vigenza_date desc, id desc);

create index if not exists law_commits_version_id_idx
  on law_versioning.law_commits (version_id);

create index if not exists law_commits_parent_id_idx
  on law_versioning.law_commits (parent_commit_id)
  where parent_commit_id is not null;

-- 6. Diff granulari per nodo e parola per parola (jsonb compatto)
create table if not exists law_versioning.law_node_diffs (
  id bigint generated always as identity primary key,
  commit_id bigint not null references law_versioning.law_commits(id) on delete cascade,
  node_key text not null,
  eid text not null default '',
  node_type text not null,
  change_type text not null check (change_type in ('added', 'modified', 'removed')),
  old_node_hash text references law_versioning.law_nodes(node_hash),
  new_node_hash text references law_versioning.law_nodes(node_hash),
  word_diff jsonb,
  words_added integer not null default 0,
  words_deleted integer not null default 0
);

create index if not exists law_node_diffs_commit_idx
  on law_versioning.law_node_diffs (commit_id, change_type);

create index if not exists law_node_diffs_old_hash_idx
  on law_versioning.law_node_diffs (old_node_hash)
  where old_node_hash is not null;

create index if not exists law_node_diffs_new_hash_idx
  on law_versioning.law_node_diffs (new_node_hash)
  where new_node_hash is not null;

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
  unique (commit_id, source_urn)
);

create index if not exists law_commit_sources_commit_idx
  on law_versioning.law_commit_sources (commit_id);

create index if not exists law_commit_sources_urn_idx
  on law_versioning.law_commit_sources (source_urn, event_date desc);

create index if not exists law_commit_sources_codice_idx
  on law_versioning.law_commit_sources (source_codice, event_date desc)
  where source_codice is not null;
