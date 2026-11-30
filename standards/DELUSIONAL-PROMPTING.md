# DELUSIONAL PROMPTING — Target Ambisius yang Terukur

> **Aturan #26 di [RULES-OF-THE-GAME.md](../RULES-OF-THE-GAME.md). WAJIB di semua fase Loop V2.**
> Setiap target, spec, plan, task, prompt fase, dan brief subagent ditulis dalam bentuk **paling ambisius yang masih bisa diukur**.

---

Target ekstrem hanya aman bila dijaga **pagar PG-01..10** di bawah. Tanpa pagar, agent cenderung "curang" demi angka.

## 🎯 Kenapa

Target kecil menghasilkan tambal sulam: agent berhenti di perubahan pertama yang terasa cukup. Target ekstrem memaksa
cara yang berbeda secara mendasar — ganti algoritma, buang satu lapisan, ubah bentuk data, hapus fitur ganda. Invarian
("tanpa merusak …") menjaga ambisi itu tetap aman, dan pengukuran menjaganya tetap jujur.

## 🧮 Rumus

```
[target ekstrem berangka] pada [skala nyata] tanpa [invarian yang tidak boleh berubah]
```

| Bagian | Wajib berisi | Contoh |
|--------|--------------|--------|
| Target ekstrem | angka: 10x, 100x, setengah, nol, setiap | "100x lebih cepat", "hapus setengah" |
| Skala nyata | ukuran data / cakupan yang sebenarnya | "pada data 10.000 baris", "seluruh basis kode" |
| Invarian | perilaku yang dikunci test | "tanpa mengubah perilaku penyimpanan", "tanpa merusak satu pun fitur" |

Prompt yang kehilangan salah satu bagian — tanpa angka, tanpa skala, atau tanpa invarian — **tidak dipakai** di plan,
spec, task, prompt fase, maupun brief subagent. Kalau permintaan user datang dalam bentuk umum, agent menuliskannya
ulang dengan rumus ini di plan dan menunjukkan rumusannya ke user.

## 🚀 Pola Baku (DP-01..04)

| Kode | Area | Prompt delusional | Status |
|------|------|-------------------|--------|
| **DP-01** | Performa | *"Buat waktu muat halaman ini 100x lebih cepat pada data 10.000 baris tanpa mengubah perilaku penyimpanan."* | WAJIB |
| **DP-02** | Kebersihan kode | *"Hapus setengah dari basis kode ini tanpa merusak satu pun fitur yang berjalan."* | WAJIB (lihat PG-06) |
| **DP-03** | Perencanaan | *"Abaikan berapa lama tim manusia mengerjakannya atau fase v1 yang disederhanakan. Bangun langsung bentuk akhir yang paling ambisius."* | ANJURAN — di dalam lingkup yang disetujui user (PG-07) |
| **DP-04** | Testing | *"Ubah setiap bug yang pernah kita perbaiki menjadi property test otomatis."* | WAJIB |

Pola lain boleh dibuat selama mengikuti rumus di atas. Contoh per fase ada di bawah.

## 🗺️ Penerapan per Fase

| Fase | Pola utama |
|------|------------|
| 01 Planning | DP-03 (anjuran, PG-07) |
| 02 Wireframe | DP-03 (anjuran, PG-07) |
| 03 Backend | DP-01 & DP-04 |
| 04 Frontend | DP-01 & DP-02 |
| 05 Audit | DP-02 & DP-04 |
| 06 Deployment | DP-03 (anjuran, PG-07) |
| 07 Improvement | DP-01, DP-02, DP-04 (+ DP-03 anjuran) |

Detail tiap fase ada di seksi **🚀 Target Delusional** pada `phases/01..07-*.md`.

## 🛡️ Pagar PG-01..10 — WAJIB

Target boleh delusional; cara mencapainya tidak boleh curang. Setiap pagar punya cara cek supaya bisa diperiksa di Review.

| Kode | Pagar | Aturan | Cara cek |
|------|-------|--------|----------|
| **PG-01** | Kunci invarian dulu | Test yang membuktikan perilaku lama (termasuk test karakterisasi baru bila belum ada) hijau **sebelum** mulai, dan test yang sama hijau sesudahnya. | Jalankan suite sebelum & sesudah; lampirkan ringkasan hasilnya. |
| **PG-02** | Test tidak boleh disentuh demi target | Dilarang menghapus, men-`skip`, mem-`only`, atau melonggarkan assertion test dalam perubahan yang mengejar target. Jumlah test sesudah ≥ sebelum. | `git diff` tidak berisi file test terhapus, `skip`/`only` baru, atau `expect` yang dibuang/dilonggarkan. |
| **PG-03** | Ukur dengan cara yang sama | Baseline dan hasil: perintah, mesin, dan data yang sama (data sebesar skala yang disebut di target), median dari ≥ 3 kali jalan. Angka perkiraan tidak sah. | Perintah ukur + angka mentah dicatat di `progress.md`. |
| **PG-04** | Benchmark jujur | Dilarang jalan pintas khusus benchmark: cache hanya untuk data uji, cabang khusus input uji, mematikan validasi/log/fitur supaya cepat. | Review diff: tidak ada kondisi yang mengenali data benchmark. |
| **PG-05** | Kejar hambatan yang nyata | DP-01 hanya untuk bagian yang **terukur** paling lambat atau melewati budget (mis. LCP > 2,5 s). Bagian yang sudah di bawah budget tidak dikejar. | Baseline menunjukkan bagian ini memang hambatan. |
| **PG-06** | Yang boleh dihapus (DP-02) | Hanya kode mati, duplikasi, dependency tak terpakai, dan fitur yang terbukti tidak dipakai. **Tidak pernah** dihapus: validasi, penanganan error, keamanan, test, aksesibilitas, terjemahan. Menghapus fitur yang terlihat user = izin user dulu. | Laporan memuat jumlah baris sebelum/sesudah **per kategori** yang dihapus. |
| **PG-07** | Lingkup user menang (DP-03) | DP-03 adalah **anjuran**: bentuk akhir paling ambisius ditulis sebagai arah, tetapi yang dikerjakan hanya lingkup yang disetujui user (mis. MVP). Sisanya dicatat sebagai opsi untuk user, tidak dikerjakan sendiri. | Setiap item di plan bisa ditelusuri ke requirement yang disetujui. |
| **PG-08** | Izin untuk perubahan besar | Perubahan skema database, perilaku yang dilihat user, format data/ekspor, atau penghapusan fitur → minta persetujuan user dulu (Aturan #10). | Persetujuan tercatat di `progress.md` / `user_requirement.md`. |
| **PG-09** | Langkah kecil yang bisa dibatalkan | Kerja di branch, commit kecil, tiap commit hijau. Test invarian merah → **revert commit itu**, bukan mengubah test-nya. | Riwayat commit: tidak ada commit merah yang dilanjutkan. |
| **PG-10** | Batas usaha & laporan jujur | Berhenti setelah 3 percobaan berturut-turut yang menambah < 10%, lalu lapor. Laporan wajib berisi: target, tercapai, cara ukur, invarian, dan **yang dikorbankan** (harus "tidak ada"). | Tabel hasil di plan terisi lengkap. |

- **Target tidak tercapai ≠ gagal**, selama pagar utuh dan angkanya jujur. Sisa jaraknya dicatat di `progress.md`
  sebagai item berikutnya.
- **Jangan turunkan target diam-diam.** Kalau target terbukti mustahil (batas fisik, jaringan, API pihak ketiga), tulis
  alasan dan angka batasnya, lalu user yang memilih target baru.

## 🧪 DP-04 — Setiap Bug Jadi Property Test

- Property test menyatakan **sifat umum** yang dilanggar bug itu (mis. "untuk setiap input valid, simpan lalu baca
  menghasilkan data yang sama"), bukan hanya satu contoh. Test regresi contoh tetap boleh ada di sampingnya.
- Pakai library property testing sesuai stack (mis. `fast-check` untuk JS/TS, `Hypothesis` untuk Python).
- Bug lama ditelusuri dari commit `fix:` dan tabel *Issue & Blocker* di `progress.md`. Hitung: berapa bug lama, berapa
  yang sudah punya property test.

## 📝 Format di Plan

| Task # | Pola | Target delusional (angka + skala) | Invarian + test pengunci | Cara ukur (PG-03) | Baseline | Hasil | Dikorbankan |
|--------|------|-----------------------------------|--------------------------|-------------------|----------|-------|-------------|
| 1 | DP-01 | Halaman X 100x lebih cepat pada 10.000 baris | Perilaku simpan tidak berubah — `x.save.test` | `npm run bench:x`, seed 10.000 baris, median 3× | 4,2 s | 0,09 s (47x) | tidak ada |

## ✅ Checklist DL-01..07

- [ ] **DL-01** Setiap task di plan punya target berangka + skala nyata + invarian
- [ ] **DL-02** Tidak ada target tanpa angka/skala/invarian di plan, spec, prompt fase, atau brief subagent
- [ ] **DL-03** Invarian dikunci test hijau sebelum Work
- [ ] **DL-04** Baseline dan hasil diukur dengan alat yang sama; angka dilaporkan apa adanya
- [ ] **DL-05** Setiap bug fix punya property test (DP-04)
- [ ] **DL-06** Gate approval, keputusan user, dan lingkup user tidak dilangkahi (PG-07, PG-08)
- [ ] **DL-07** Pagar PG-01..10 lulus: tidak ada test dihapus/dilonggarkan, tidak ada jalan pintas benchmark, tidak ada validasi/fitur dibuang tanpa izin, kolom "Dikorbankan" = tidak ada
