# Self-Improvement Memory (SIM) — Sainskerta Loop V2

> **Memori lintas-proyek yang membuat Loop V2 makin baik dari pengalaman.**
> Diadaptasi dari paper Google Cloud AI × Penn State, *"Self-Improvement Memory Enables Continual Recursive Self-Improvement"* ([arXiv 2611.18856](https://arxiv.org/abs/2611.18856)), versi ringan: tanpa eksekusi ulang, bukti diambil dari CI, review, dan koreksi user.

---

## Kenapa ada SIM

Loop V2 adalah *harness*: aturan, dokumen fase, prompt, dan checklist yang membungkus Claude Code. Selama ini harness ini hanya menyimpan **hasil akhir** (aturan versi terbaru), tidak menyimpan **kenapa** sebuah aturan ditambahkan dan **apakah terbukti membantu**. Akibatnya:

- proyek baru mengulang kesalahan yang sudah pernah terjadi di proyek lain;
- perbaikan yang dulu gagal dicoba lagi;
- aturan diubah tanpa tahu fungsinya semula.

SIM menyimpan riwayat itu: **masalah berulang → percobaan perbaikan → prediksi → hasil → vonis**.

## File

| File | Isi |
|------|-----|
| `memory/SIM.md` | Memori itu sendiri — indeks + satu blok per masalah berulang |
| `memory/README.md` | Aturan & template (file ini) |

### Lokasi kanonik

`SIM.md` berada di folder Loop V2 (bukan di repo proyek) supaya **terbawa ke semua proyek**.

- Baca dan tulis selalu di `$LOOP_HOME/memory/SIM.md`. `scripts/phase-runner.sh` mengisi `LOOP_HOME` otomatis dengan folder workflow ini.
- Kalau Loop V2 disalin ke folder proyek (`cp -r`), set `LOOP_HOME=/path/ke/loop-v2-induk` sebelum menjalankan `phase-runner.sh`; salinan `memory/` di proyek **hanya cadangan baca**.
- Perubahan SIM di-commit ke repo Loop V2 dengan pesan `sim: <P-xxx> <ringkas>`.

---

## Apa yang masuk SIM — dan yang tidak

**Masuk** — masalah tentang *cara kerja*:
- perilaku agent yang berulang (mis. menandai selesai tanpa menjalankan test, menebak keputusan arsitektur);
- celah di checklist/dokumen fase/prompt Loop V2 (gate lolos padahal ada masalah);
- jebakan tooling/stack yang muncul di lebih dari satu proyek (mis. migrasi gagal di Neon karena X);
- koreksi user yang menunjukkan aturan belum jelas.

**Tidak masuk:**
- bug aplikasi sekali-jadi → cukup di tabel `Issue & Blocker` di `progress.md`;
- secret, kredensial, data pribadi, isi data user (Aturan #19 & `standards/TWELVE-FACTOR.md`);
- opini tanpa bukti.

---

## Kapan menulis

| Pemicu | Aksi |
|--------|------|
| Root cause yang **sama** muncul **kedua kalinya** (proyek mana pun) | Buka masalah baru `P-xxx`, atau tambahkan ke yang sudah ada |
| Gate/review/CI gagal karena celah proses, bukan karena bug biasa | Buka/tambah masalah |
| User mengoreksi cara kerja agent | Buka/tambah masalah (kutip koreksinya sebagai bukti) |
| Akan mengubah cara kerja (aturan, dokumen fase, checklist, template, prompt, `CLAUDE.md` proyek, script) untuk mengatasi masalah | Tulis **attempt** + **prediksi** SEBELUM perubahan diterapkan |
| Review/CI selesai setelah perubahan | Isi **hasil** + **vonis** + **bukti** |

---

## Siklus (menempel di setiap fase)

```
AWAL FASE → RECALL: baca SIM.md utuh. Masalah mana yang relevan dengan fase/task ini?
            Kalau akan mengubah cara kerja: tulis attempt + PREDIKSI dulu.
KERJAKAN  → langkah-langkah fase.
CEK       → self-check fase (test, checklist output fase, audit di fase 05).
REFLECT   → cek prediksi vs kenyataan, isi hasil + vonis + bukti.
            Root cause baru yang berulang? → buka P-xxx.
UPDATE    → progress.md + state + commit (termasuk perubahan SIM.md).
```

Fase yang WAJIB menjalankan Recall & Reflect: **01 Planning, 03 Backend, 04 Frontend, 05 Audit**. Fase 07 merawat SIM.

---

## Aturan menulis

1. **Kelompokkan per akar masalah, bukan per proyek.** Satu `P-xxx` mengumpulkan semua percobaan dari semua proyek. Nama masalah ditulis sebagai *pola situasi* ("agent menandai task selesai tanpa menjalankan test"), bukan fakta proyek ("tabel nilai Rapor Santri error").
2. **Cari dulu sebelum membuka masalah baru.** Kalau akar masalahnya sama dengan `P-xxx` yang ada, tambahkan attempt ke sana. Kalau ternyata dua masalah sama, gabungkan dan tulis `P-007 → digabung ke P-003`.
3. **Prediksi ditulis sebelum perubahan.** Sebutkan yang bisa dicek: "test X lulus", "gate 02 tidak lagi ditolak karena drawer", "user tidak perlu mengoreksi hal yang sama lagi di 2 proyek berikutnya".
4. **Kegagalan tetap dicatat.** Vonis `➖ tidak berefek` dan `❌ memperburuk` sama berharganya dengan `✅ membantu` — itu yang mencegah percobaan gagal diulang.
5. **Bukti harus bisa diperiksa.** Link PR/commit/run CI, baris di `review-checklist.md`, atau kutipan koreksi user beserta tanggal. Tanpa bukti → vonis tetap `⏳ menunggu`.
6. **Catat model/agent** yang menjalankan (mis. `Claude Opus 5.5 via Claude Code`, `OpenClaw`). Perbaikan yang cocok untuk satu model belum tentu cocok untuk model lain.
7. **Baca utuh, jangan diringkas.** SIM.md dibaca seluruhnya di awal setiap fase yang wajib Recall. Jaga tetap ringkas (lihat *Perawatan*).

## Vonis

| Simbol | Arti |
|:---:|------|
| ⏳ | Menunggu bukti |
| ✅ | Membantu — prediksi terbukti |
| ◐ | Sebagian — sebagian prediksi terbukti |
| ➖ | Tidak berefek |
| ❌ | Memperburuk — harus di-revert, catat alasannya |

## Status masalah

| Status | Arti |
|--------|------|
| `open` | Belum ada perbaikan yang terbukti |
| `solved` | Ada attempt ✅, belum diuji di proyek lain |
| `promoted → <file / Aturan #>` | Sudah jadi aturan/checklist permanen (dengan approval user) |
| `dropped` | Tidak relevan lagi (tulis alasannya) |

---

## Promosi ke aturan permanen — WAJIB approval user

Masalah boleh **diusulkan** jadi aturan/checklist permanen kalau:
- ada **≥ 2 attempt ✅** di **≥ 2 proyek berbeda**, dan
- tidak ada attempt ❌ yang belum dijelaskan.

Usulan ditulis di `user_requirement.md` (blok approval). Aturan permanen **tidak pernah** diubah tanpa persetujuan user (sejalan dengan Aturan #10). Setelah disetujui: terapkan, lalu ubah status menjadi `promoted → <file / Aturan #>`.

## Perawatan (Fase 07, berkala)

- Gabungkan masalah yang sama.
- Masalah `promoted`: ringkas tabel attempt-nya menjadi 1 baris "lihat <file>".
- Masalah `dropped` > 90 hari: pindahkan ke `memory/archive/`.
- Target: `SIM.md` di bawah ±400 baris supaya tetap bisa dibaca utuh.

---

## Template masalah

Salin ke `SIM.md`, lalu tambahkan satu baris ke tabel **Indeks**.

```markdown
### P-001 · <pola masalah, ditulis sebagai situasi>

- **Akar masalah (hipotesis):** <kenapa ini terjadi>
- **Cara mendeteksi:** <gejala / check yang gagal>
- **Pertama tercatat:** YYYY-MM-DD · <proyek> · <fase>
- **Status:** open

| # | Tanggal | Proyek · Fase | Perubahan (apa + kenapa) | File diubah | Prediksi (ditulis sebelum) | Hasil (ditulis sesudah) | Vonis | Bukti | Model / Agent |
|---|---------|---------------|--------------------------|-------------|----------------------------|-------------------------|:-----:|-------|---------------|
| 1 | | | | | | | ⏳ | | |
```

## Contoh pengisian (ilustrasi, bukan data nyata)

```markdown
### P-001 · Agent menandai task selesai tanpa menjalankan test

- **Akar masalah (hipotesis):** checklist fase hanya meminta "task dieksekusi", tidak meminta bukti test dijalankan.
- **Cara mendeteksi:** CI merah setelah task ditandai ✅; review menemukan test belum pernah dijalankan.
- **Pertama tercatat:** 2026-10-02 · proyek-a · 03-BACKEND
- **Status:** solved

| # | Tanggal | Proyek · Fase | Perubahan (apa + kenapa) | File diubah | Prediksi (ditulis sebelum) | Hasil (ditulis sesudah) | Vonis | Bukti | Model / Agent |
|---|---------|---------------|--------------------------|-------------|----------------------------|-------------------------|:-----:|-------|---------------|
| 1 | 2026-10-02 | proyek-a · 03 | Tambah kalimat "jalankan test" di prompt fase | `orchestrator/phase-prompts/03-backend.txt` | CI tidak merah lagi setelah task ✅ | CI masih merah 2× di WP berikutnya | ➖ | PR #41, #43 | Claude Code |
| 2 | 2026-10-09 | proyek-a · 03 | Checklist wajib menempel output test di progress.md | `templates/progress.md` | Tidak ada task ✅ dengan CI merah selama 5 WP | 0 kejadian di 6 WP | ✅ | PR #47–#52 | Claude Code |
```
