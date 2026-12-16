-- ============================================================================
-- LORE NUSANTARA (Bab 1: Jalur Rempah) — Setup Tabel & RLS Supabase
-- Jalankan 1 kali di: Supabase Dashboard -> SQL Editor -> New Query -> Run
-- ============================================================================

create table if not exists public.lore_nusantara_progress (
  student_id     text primary key,
  nama           text not null default 'Penjelajah',
  kelas          text not null default 'X-1',
  bandar_asal    text default 'Gresik',
  level_num      integer not null default 1,
  level_title    text not null default 'Awak Muda',
  xp             integer not null default 0,
  progres_pct    integer not null default 0,
  materi_done    integer not null default 0,
  bandar_done    integer not null default 0,
  misi_done      integer not null default 0,
  misi_completed boolean not null default false,
  arsip_correct  integer not null default 0,
  arsip_total    integer not null default 10,
  quiz_score     integer not null default 0,
  quiz_correct   integer not null default 0,
  quiz_total     integer not null default 15,
  badges         text default '-',
  refleksi_1     text default '',
  refleksi_2     text default '',
  refleksi_3     text default '',
  state_json     jsonb,
  updated_at     timestamptz not null default now()
);

-- Indeks agar tampilan Rekap Kelas & Leaderboard cepat
create index if not exists idx_lore_progress_kelas
  on public.lore_nusantara_progress (kelas);

create index if not exists idx_lore_progress_xp
  on public.lore_nusantara_progress (xp desc, updated_at desc);

-- Aktifkan Row Level Security (RLS)
alter table public.lore_nusantara_progress enable row level security;

-- Kebijakan akses aman untuk publishable key (boleh baca, simpan & perbarui; tidak boleh hapus massal)
drop policy if exists "lore_public_select" on public.lore_nusantara_progress;
create policy "lore_public_select"
  on public.lore_nusantara_progress
  for select
  to anon, authenticated
  using (true);

drop policy if exists "lore_public_insert" on public.lore_nusantara_progress;
create policy "lore_public_insert"
  on public.lore_nusantara_progress
  for insert
  to anon, authenticated
  with check (char_length(student_id) >= 4 and char_length(nama) >= 1);

drop policy if exists "lore_public_update" on public.lore_nusantara_progress;
create policy "lore_public_update"
  on public.lore_nusantara_progress
  for update
  to anon, authenticated
  using (true)
  with check (char_length(student_id) >= 4 and char_length(nama) >= 1);
