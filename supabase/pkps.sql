-- ============================================================
-- After Sales Tracker - Mitra IPE Sampit : menu PKPS
-- Jalankan SEKALI di Supabase -> SQL Editor -> New query -> tempel seluruh isi -> Run.
-- Aman dijalankan ulang: tidak menghapus atau mengubah data yang sudah ada.
-- Membutuhkan fungsi is_member() dan can_edit() dari supabase/schema.sql (sudah ada di database live).
-- ============================================================

-- ---------- 1. Tabel ----------
create table if not exists public.pkps (
  id text not null default '',
  customer_id text not null default '',
  customer text not null default '',
  tgl_mulai text not null default '',
  jatuh_tempo text not null default '',
  diskon numeric(20,2) not null default 0,
  skema text not null default '',
  catatan text not null default '',
  riwayat text not null default '',
  dibuat_oleh text not null default '',
  dibuat text not null default '',
  diubah_oleh text not null default '',
  diubah text not null default '',
  seq bigint generated always as identity,
  primary key (id)
);
create unique index if not exists pkps_seq_idx on public.pkps (seq);

-- ---------- 2. Row Level Security ----------
-- Baca: semua anggota aktif. Tulis: Admin & Sales (can_edit), sama seperti data Customer.
alter table public.pkps enable row level security;
revoke all on table public.pkps from anon;
revoke truncate on table public.pkps from authenticated;
grant select, insert, update, delete on table public.pkps to authenticated;
drop policy if exists pkps_read on public.pkps;
create policy pkps_read on public.pkps for select to authenticated using (public.is_member());
drop policy if exists pkps_ins on public.pkps;
create policy pkps_ins on public.pkps for insert to authenticated with check (public.can_edit());
drop policy if exists pkps_upd on public.pkps;
create policy pkps_upd on public.pkps for update to authenticated using (public.can_edit()) with check (public.can_edit());
drop policy if exists pkps_del on public.pkps;
create policy pkps_del on public.pkps for delete to authenticated using (public.can_edit());

-- ---------- 3. Data awal dari PKPS_SPT_8.xlsx (73 customer) ----------
-- Hanya diisi bila tabel masih KOSONG, jadi aman bila berkas ini dijalankan ulang:
-- data yang sudah diubah lewat aplikasi tidak akan tertimpa atau dobel.
-- Kolom "Status" di Excel tidak disimpan: status dihitung otomatis dari jatuh tempo.
insert into public.pkps (id, customer_id, customer, tgl_mulai, jatuh_tempo, diskon, skema, catatan, riwayat, dibuat_oleh, dibuat, diubah_oleh, diubah)
select * from (values
  ('KPKS0001', 'C0011', 'SURYA SAWIT SEJATI PT', '2023-10-03', '2024-10-03', 5, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0002', 'C0006', 'CV. SAMI JAYA', '2023-10-03', '2024-10-03', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0003', 'C0065', 'MULIA SAWIT AGRO LESTARI PT', '2017-12-04', '2018-12-04', 5, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0004', 'C0026', 'SARANA PRIMA MULTI NIAGA, PT', '2024-02-05', '2025-02-05', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0005', 'C0020', 'FLORA NUSA PERDANA PT', '2024-02-05', '2025-02-05', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0006', 'C0064', 'MITRA JAYA CEMERLANG, PT', '2024-02-05', '2025-02-05', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0007', 'C0067', 'NUSANTARA SAWIT PERSADA PT', '2024-06-07', '2025-06-07', 20, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0008', 'C0049', 'BORNEO SAWIT PERDANA PT', '2024-06-07', '2025-06-07', 20, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0009', 'C0044', 'SUMBERMAS SENTOSA, PT', '2023-10-09', '2024-10-09', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0010', 'C0156', 'SUKSES KARYA MANDIRI PT', '2023-10-10', '2024-10-10', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0011', 'C0114', 'GAWI BAHANDEP SAWIT MEKAR PT', '2023-09-12', '2024-09-11', 15, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0012', 'C0031', 'BERKAT NABATI SEJAHTERA PT', '2024-11-12', '2025-11-12', 12.5, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0013', 'C0061', 'KALIMANTAN PRIMA AGRO MANDIRI, PT', '2024-11-12', '2025-11-12', 12.5, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0014', 'C0073', 'SUKSES KARYA SAWIT PT', '2024-11-12', '2025-11-12', 12.5, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0015', 'C0034', 'BUMI SAWIT SEJAHTERA PT', '2024-11-12', '2025-11-12', 12.5, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0016', 'C0060', 'INDOTRUBA TENGAH PT', '2025-01-14', '2026-01-14', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0017', 'C0158', 'TEGUH SEMPURNA PT', '2025-01-14', '2026-01-14', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0018', 'C0007', 'AGRO WANA LESTARI PT', '2024-11-14', '2025-11-14', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0019', 'C0001', 'AGRO BUKIT PT', '2024-11-14', '2025-11-14', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0020', 'C0017', 'SUPARDI', '2025-01-16', '2026-01-16', 7.5, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0021', 'C0030', 'ARCHIPELAGO TIMUR ABADI PT', '2024-09-18', '2025-09-18', 12, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0022', 'C0022', 'KARYA DEWI PUTRA PT', '2024-09-18', '2025-09-18', 12, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0023', 'C0038', 'KALIMANTAN RIA SEJAHTERA PT', '2024-09-18', '2025-09-18', 12, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0024', 'C0069', 'PUTRA KATINGAN PRATAMA PT', '2024-01-19', '2025-01-19', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0025', 'C0100', 'BUMI SAWIT KENCANA PT', '2024-05-20', '2025-05-20', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0026', 'C0122', 'KARUNIA KENCANA PERMAI SEJATI PT', '2024-05-20', '2025-05-20', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0027', 'C0023', 'KERRY SAWIT INDONESIA PT', '2024-05-20', '2025-05-20', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0028', 'C0131', 'MENTAYA SAWIT MAS PT', '2024-05-20', '2025-05-20', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0029', 'C0024', 'MUSTIKA SEMBULUH PT', '2024-05-20', '2025-05-20', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0030', 'C0027', 'SARANA TITIAN PERMATA PT', '2024-05-20', '2025-05-20', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0031', 'C0014', 'CV. EXPRESS', '2024-06-24', '2025-06-24', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0032', 'C0058', 'GUNUNG SEJAHTERA YOLI MAKMUR PT', '2024-02-26', '2025-02-26', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0033', 'C0055', 'GUNUNG SEJAHTERA DUA INDAH, PT', '2024-02-26', '2025-02-26', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0034', 'C0076', 'SURYAINDAH NUSANTARAPAGI, PT', '2024-02-26', '2025-02-26', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0035', 'C0057', 'GUNUNG SEJAHTERA PUTI PESONA PT', '2024-02-26', '2025-02-26', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0036', 'C0042', 'NIRMALA AGRO LESTARI PT', '2024-02-26', '2025-02-26', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0037', 'C0056', 'GUNUNG SEJAHTERA IBU PERTIWI PT', '2024-02-26', '2025-02-26', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0038', 'C0037', 'INDO SAWIT KEKAL PT', '2019-08-27', '2020-08-26', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0039', 'C0068', 'POLIPLANT SEJAHTERA, PT', '2019-08-27', '2020-08-26', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0040', 'C0008', 'ANDES AGRO INVESTAMA,PT', '2019-08-27', '2020-08-26', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0041', 'C0033', 'BUANA ARTHA SEJAHTERA PT', '2023-02-20', '2023-12-31', 20, 'KONTRAK SMART PRICE LIST', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0042', 'C0003', 'AGROKARYA PRIMALESTARI PT', '2023-02-20', '2023-12-31', 20, 'KONTRAK SMART PRICE LIST', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0043', 'C0029', 'AGROLESTARI SENTOSA PT', '2023-02-20', '2023-12-31', 20, 'KONTRAK SMART PRICE LIST', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0044', 'C0009', 'BINASAWIT ABADIPRATAMA PT', '2023-02-20', '2023-12-31', 20, 'KONTRAK SMART PRICE LIST', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0045', 'C0010', 'MITRAKARYA AGROINDO PT', '2023-02-20', '2023-12-31', 20, 'KONTRAK SMART PRICE LIST', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0046', 'C0032', 'BUANA ADHITAMA PT', '2023-02-20', '2023-12-31', 20, 'KONTRAK SMART PRICE LIST', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0047', 'C0047', 'ADITUNGGAL MAHAJAYA PT', '2023-02-20', '2023-12-31', 20, 'KONTRAK SMART PRICE LIST', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0048', 'C0077', 'SUSANTRI PERMAI, PT', '2024-01-01', '2024-12-31', 20, 'KONTRAK GENTING PRICE LIST', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0049', 'C0004', 'KAPUAS MAJU JAYA, PT', '2024-01-01', '2024-12-31', 20, 'KONTRAK GENTING PRICE LIST', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0050', 'C0019', 'DWIE WARNA KARYA', '2024-01-01', '2024-12-31', 20, 'KONTRAK GENTING PRICE LIST', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0051', 'C0130', 'MAJU ANEKA SAWIT PT', '', '', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0052', 'C0041', 'MUSIRAWAS CITRA HARPINDO', '', '', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0053', 'C0015', 'MIDIANOR', '', '', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0054', 'C0086', 'ANUGERAH PALM INDONESIA, PT', '', '', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0055', 'C0002', 'HARAPAN SAWIT LESTARI PT', '', '', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0056', 'C0099', 'BUMI PELITA ABADI CV', '', '', 1, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0057', 'C0040', 'MAYA AGRO INVESTAMA, PT', '', '', 1, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0058', 'C0079', 'TERATAI MAS PERKASA, PT', '', '', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0059', 'C0075', 'SUMUR PANDANWANGI PT', '', '', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0060', 'C0078', 'SYAHRIL', '', '', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0061', 'C0036', 'CV. SINAR BAUNTUNG', '', '', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0062', 'C0159', 'TELAGA SARI PERSADA PT', '', '', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0063', 'C0013', 'ANDES SAWIT LESTARI, PT', '', '', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0064', 'C0048', 'ANDES SAWIT MAS, PT', '', '', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0065', 'C0045', 'SUNGAI RANGIT PT', '', '', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0066', 'C0063', 'M. JAMIN', '', '', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0067', 'C0052', 'EAGLE HIGH PLANTATIONS, Tbk PT', '', '', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0068', 'C0081', 'USAHA AGRO INDONESIA PT', '', '', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0069', 'C0089', 'BANGUN BATARA RAYA, PT', '2024-09-18', '2025-09-18', 12, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0070', 'C0154', 'SINAR MAS SUPER AIR, PT', '2023-02-20', '2023-12-31', 0, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0071', 'C0028', 'TAPIAN NADENGGAN PT', '2023-02-20', '2023-12-31', 20, 'KONTRAK SMART PRICE LIST', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0072', 'C0035', 'CITRA KARYA SENTOSA, CV', '2023-10-02', '2024-10-02', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00'),
  ('KPKS0073', 'C0148', 'ROSWELL KARYA ABADI, PT', '2024-07-02', '2025-06-30', 10, '', '', '', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00', 'impor PKPS_SPT_8.xlsx', '2026-12-01 00:00:00')
) as v(id, customer_id, customer, tgl_mulai, jatuh_tempo, diskon, skema, catatan, riwayat, dibuat_oleh, dibuat, diubah_oleh, diubah)
where not exists (select 1 from public.pkps);

-- Cek hasil: harus 73 baris
select count(*) as jumlah_pkps from public.pkps;
