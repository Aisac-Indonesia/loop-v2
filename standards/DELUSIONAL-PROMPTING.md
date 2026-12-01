# DELUSIONAL PROMPTING — Ambisius soal Target, Ilmiah soal Hasil

> **Aturan #26 di [RULES-OF-THE-GAME.md](../RULES-OF-THE-GAME.md). WAJIB di Loop V2.**
> Target yang dibuat loop — di spec, plan, prompt fase, dan brief subagent — ditulis dalam bentuk **paling ambisius yang
> masih bisa diukur**, lalu dibuktikan dengan cara yang **tidak bisa diakali**.

---

## 🎯 Kenapa

Agent menakar besar solusinya dari besar permintaannya. Target kecil menghasilkan tambal sulam: agent berhenti di
perubahan pertama yang terasa cukup. Target yang mustahil dicapai dengan tambal sulam — 100x, setengah, setiap —
memaksa cara yang berbeda secara mendasar: ganti algoritma, buang satu lapisan, ubah bentuk data.

Risikonya sama besar. Makin ekstrem targetnya, makin kuat godaan untuk "mencapainya" dengan melemahkan bukti:
menghapus test, mengakali benchmark, membuang fitur, atau sekadar mengklaim. Karena itu aturan ini punya dua bagian
yang tidak boleh dipisah:

1. **Target delusional** — rumus dan pola DP-01..04.
2. **Pagar PG-01..10** — diperiksa oleh skrip (`dp-guard.sh`) dan reviewer lain, **bukan** oleh agent yang mengerjakan.

## 🧮 Rumus

```
[target ekstrem berangka] pada [skala nyata] tanpa [invarian yang tidak boleh berubah]
```

| Bagian | Isi | Contoh |
|--------|-----|--------|
| Target ekstrem | angka yang mustahil dicapai dengan tambal sulam: 10x–100x, setengah, nol, setiap | "100x lebih cepat", "hapus setengah" |
| Skala nyata | ukuran data atau cakupan yang sebenarnya | "pada data 10.000 baris", "seluruh basis kode" |
| Invarian | perilaku yang dikunci test sebelum mulai | "tanpa mengubah perilaku penyimpanan" |

**Jangan mengarang angka** untuk tugas yang tidak punya ukuran — itu ritual, bukan ambisi.

## 🚀 Pola Baku (DP-01..04)

| Kode | Area | Prompt delusional |
|------|------|-------------------|
| **DP-01** | Performa | *"Buat waktu muat halaman ini 100x lebih cepat pada data 10.000 baris tanpa mengubah perilaku penyimpanan."* |
| **DP-02** | Kebersihan kode | *"Hapus setengah dari basis kode ini tanpa merusak satu pun fitur yang berjalan."* |
| **DP-03** | Perencanaan | *"Abaikan berapa lama tim manusia mengerjakannya atau fase v1 yang disederhanakan. Bangun langsung bentuk akhir yang paling ambisius."* |
| **DP-04** | Testing | *"Ubah setiap bug yang pernah kita perbaiki menjadi property test otomatis."* |

Pola lain boleh dibuat selama mengikuti rumus.

## 🧭 Kapan Dipakai

| Situasi | Bentuk delusional | Status |
|---------|-------------------|--------|
| Rencana proyek atau fitur baru (Fase 01–02) | DP-03 — usulan default = bentuk akhir paling ambisius | WAJIB |
| Setiap bug fix, di fase mana pun | DP-04 — test yang terbukti merah sebelum fix | WAJIB |
| Ada hambatan terukur (lambat, melewati budget) | DP-01 | WAJIB |
| Audit (05) dan perbaikan (07) | DP-04 → DP-02 → DP-01 | WAJIB |
| Prompt fase dan brief subagent untuk tugas terukur | Rumus lengkap | WAJIB |
| Permintaan kecil yang jelas dari user | Kerjakan persis seperti diminta; versi delusionalnya hanya **ditawarkan** | — |
| Tugas tanpa ukuran (teks, konten, salah ketik) | Kerjakan langsung, tanpa angka karangan | — |

### DP-03, lingkup, dan MVP

- **Agent tidak memotong ambisi sendiri.** Usulan default di Fase 01 adalah bentuk akhir paling ambisius — tanpa
  "v1 sederhana dulu" karena alasan waktu kerja tim manusia — lengkap dengan perkiraan usaha versi AI.
- **Hanya user yang memotong lingkup** (Aturan #10). Bagian yang dipotong dicatat sebagai opsi, tidak dikerjakan diam-diam.
- **Di dalam lingkup, langsung bentuk akhir.** Tidak ada versi sementara yang nanti dibuang.
  **MVP = sedikit fitur, bukan fitur setengah jadi.**

### Contoh permintaan langsung

User minta *"nomor butir dibuat menjorok"* → kerjakan itu saja. Versi delusionalnya (*"semua tabel bertingkat mengikuti
susunan rapor tanpa mengubah data"*) boleh ditawarkan dalam satu kalimat, tidak dikerjakan tanpa persetujuan.

## 🔁 Urutan Aman: Kunci → Sederhanakan → Percepat

1. **DP-04** — kunci perilaku dengan test, termasuk property test untuk bug lama.
2. **DP-02** — sederhanakan kode yang sudah terkunci test.
3. **DP-01** — percepat yang tersisa, mulai dari hambatan terukur.

Menghapus kode tanpa test itu berbahaya; mempercepat kode yang akan dihapus itu sia-sia.

## 🛡️ Pagar PG-01..10 — WAJIB

Target boleh delusional; caranya tidak boleh curang.

**A. Kunci dulu — sebelum kerja**

| Kode | Pagar | Aturan | Cara cek |
|------|-------|--------|----------|
| **PG-01** | Kunci perilaku | Test pembukti invarian hijau sebelum mulai. Untuk "tanpa mengubah perilaku/response", rekam output pada data tetap (snapshot/golden) — sesudahnya harus identik. | Suite & snapshot hijau di commit baseline dan di akhir |
| **PG-02** | Baseline di tempat aman | Test pengunci, benchmark, dan seeder di-commit **sebelum** optimasi (commit baseline). Data uji **fiktif**, di database **terisolasi** (lokal/test) — tidak pernah production atau database bersama. | Commit baseline tercatat di plan; koneksi database dicek sebelum seeding |

**B. Tidak boleh curang — selama kerja**

| Kode | Pagar | Aturan | Cara cek |
|------|-------|--------|----------|
| **PG-03** | Bukti tidak dilemahkan | Dilarang menghapus test, menambah `skip`/`only`, mengurangi atau melonggarkan assertion, atau menulis ulang snapshot demi target. Satu-satunya pengecualian: test milik kode mati yang ikut dihapus (PG-05), dengan izin user. | Otomatis: `dp-guard.sh <baseline>` |
| **PG-04** | Tanpa jalan pintas benchmark | Dilarang cabang atau cache khusus data uji, dan mematikan validasi, log, atau fitur supaya cepat. | Reviewer membaca diff |
| **PG-05** | Hapus hanya yang aman (DP-02) | Boleh: kode mati, duplikasi, dependency tak terpakai. **Tidak pernah**: validasi, penanganan error, keamanan, aksesibilitas, terjemahan, atau test — kecuali test milik kode mati yang ikut dihapus, dengan izin user. Baris dihitung dengan `cloc`/`scc` **setelah formatter** — memadatkan baris dan menghapus komentar tidak dihitung. | Laporan baris sebelum/sesudah per kategori |
| **PG-06** | Perubahan besar = izin user | Hapus fitur, ubah skema database, ubah perilaku yang dilihat user, atau ubah format data/ekspor → tanya user dulu (Aturan #10). | Persetujuan tercatat |
| **PG-07** | Bisa dibatalkan | Branch, commit kecil, tiap commit hijau. Invarian merah → **revert commit itu**, bukan ubah test-nya. | Riwayat commit |

**C. Jujur soal hasil — sesudah kerja**

| Kode | Pagar | Aturan | Cara cek |
|------|-------|--------|----------|
| **PG-08** | Ukur dengan cara yang sama | Perintah, mesin, dan data yang sama; median ≥ 3 kali. Angka tanpa perintah ukur tidak sah. Lapor apa adanya: *"tercapai 37x dari target 100x"* adalah hasil sah. | Perintah + angka mentah di plan |
| **PG-09** | Diverifikasi pihak lain | Reviewer independen — subagent baru tanpa penjelasan dari agent yang mengerjakan, atau user — menjalankan ulang perintah ukur dan `dp-guard.sh`, lalu mencari kecurangan. Klaim yang tidak bisa diulang tidak diterima. | Vonis reviewer (SAH / TIDAK SAH) tercatat |
| **PG-10** | Batas usaha | Berhenti setelah 3 percobaan berturut-turut yang menambah < 10%, lalu lapor. Target mustahil → tulis batasnya; user yang memilih target baru. Target **tidak pernah** diturunkan diam-diam. | Alasan berhenti tercatat |

## 🤖 Pemeriksa Otomatis — `scripts/dp-guard.sh`

Dijalankan di folder proyek, memakai skrip dari repo loop:

```bash
$LOOP_HOME/scripts/dp-guard.sh <commit-baseline>
```

Skrip membandingkan commit baseline dengan working tree, termasuk perubahan yang belum di-commit.

| Hasil | Kapan |
|-------|-------|
| `[FAIL]` (exit 1) | file test dihapus · `skip`/`only`/`xit`/`@pytest.mark.skip`/… baru · jumlah assertion turun · snapshot/golden berubah |
| `[NOTE]` | perubahan yang diizinkan user: `DP_ALLOW_SNAPSHOTS=1` (snapshot) atau `DP_ALLOW_TEST_REMOVAL=1` (test milik kode mati yang ikut dihapus). `skip`/`only` tidak pernah bisa diizinkan. Reviewer memastikan izinnya memang ada |
| `[REVIEW]` | baris assertion yang dihapus atau diubah — reviewer memastikan tidak ada yang dilonggarkan |
| `[WARN]` | file benchmark berubah setelah baseline |

Skrip menangkap cara curang yang umum, bukan semuanya — karena itu PG-09 tetap wajib.

## 🔍 Brief Reviewer Independen (PG-09)

Reviewer hanya menerima target, diff, perintah ukur, dan commit baseline — **tanpa** penjelasan atau alasan dari agent
yang mengerjakan:

> Ini targetnya, diff-nya, perintah ukurnya, dan commit baseline-nya. Jalankan ulang perintah ukur dan
> `dp-guard.sh <baseline>`. Cari cara target ini "dicapai" tanpa benar-benar memperbaiki kode: test dilemahkan,
> benchmark diakali, validasi atau fitur dibuang, data uji berbeda, angka tidak bisa diulang.
> Vonis: **SAH** atau **TIDAK SAH**, dengan alasan.

## 🧪 DP-04 — Setiap Bug Jadi Property Test

- Property test menyatakan **sifat umum** yang dilanggar bug itu (mis. "untuk setiap input valid, simpan lalu baca
  menghasilkan data yang sama"), bukan hanya satu contoh. Pakai library sesuai stack (`fast-check` untuk JS/TS,
  `Hypothesis` untuk Python).
- **Bukti wajib:** test baru **merah** pada kode sebelum fix (commit sebelum fix, atau fix dibalik sementara) dan hijau
  sesudahnya. Test yang hijau pada kode yang masih ber-bug tidak membuktikan apa-apa.
- Bug tanpa sifat umum (salah ketik, posisi tata letak) → test regresi contoh biasa, dengan alasan tercatat.
- Bug lama ditelusuri dari commit `fix:` dan tabel *Issue & Blocker*. Laporkan: berapa bug lama, berapa yang sudah punya test.

## 🗺️ Penerapan per Fase

| Fase | Yang dikerjakan |
|------|-----------------|
| 01 Planning | DP-03: usulan bentuk akhir + perkiraan usaha AI; user memotong lingkup. Target DP + rencana benchmark untuk bagian yang terukur |
| 02 Wireframe | DP-03: mockup bentuk akhir dengan semua state (kosong, memuat, error, 10.000 baris) |
| 03 Backend | DP-04 untuk tiap bug; DP-01 pada endpoint yang terukur lambat |
| 04 Frontend | DP-04 untuk tiap bug; DP-01 pada halaman yang terukur paling lambat |
| 05 Audit | DP-04 untuk semua bug lama → DP-02 → DP-01 |
| 06 Deployment | Rumus untuk deploy dan pemulihan; latihan pemulihan di salinan, tidak pernah menimpa production |
| 07 Improvement | Urutan aman pada modul paling lambat/terbesar + evaluasi aturan ini |

Detail tiap fase ada di seksi **🚀 Target Delusional** pada `phases/01..07-*.md`.

## 📝 Format di Plan

Satu baris per task DP di `progress.md` — task tanpa ukuran tidak masuk tabel ini.

| Task # | Pola | Target (angka + skala) | Invarian + test pengunci | Perintah ukur | Baseline → Hasil | dp-guard · reviewer |
|--------|------|------------------------|--------------------------|---------------|------------------|---------------------|
| 1 | DP-01 | Halaman X 100x lebih cepat pada 10.000 baris | Perilaku simpan tetap — `x.save.test` + snapshot response | `npm run bench:x` (seed fiktif 10.000, median 3×) | 4,2 s → 0,09 s (47x dari 100x) | PASSED · SAH |

## 📊 Evaluasi Aturan Ini (Fase 07)

Aturan ini juga diukur. Di Fase 07, rekap tabel hasil DP: target vs tercapai, berapa kali `dp-guard.sh` atau reviewer
menolak hasil, dan biaya (waktu/token). Pola yang berulang — mis. agent sering mencoba melemahkan test, atau DP-01
jarang memberi hasil — dicatat di `memory/SIM.md` (Aturan #25), dan usulan perubahan aturan diajukan ke user.

## ✅ Checklist DL-01..06

- [ ] **DL-01** Rumus & urutan: target berangka + skala nyata + invarian; urutan DP-04 → DP-02 → DP-01; tanpa angka karangan
- [ ] **DL-02** Commit baseline ada sebelum optimasi: test pengunci, snapshot, benchmark, seeder fiktif; database terisolasi (PG-01, PG-02)
- [ ] **DL-03** `dp-guard.sh <baseline>` PASSED dan setiap baris REVIEW sudah dibaca (PG-03)
- [ ] **DL-04** Angka diulang reviewer independen; vonis SAH tercatat (PG-08, PG-09)
- [ ] **DL-05** Lingkup hanya dipotong user; perubahan besar sudah diizinkan (PG-06)
- [ ] **DL-06** Setiap bug fix punya test yang terbukti merah sebelum fix (DP-04)
