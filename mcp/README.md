# MCP Sainskerta Loop V2

Dua server MCP lokal, supaya Claude atau aplikasi AI lain bisa bekerja dengan repositori ini. Tanpa dependensi npm, cukup Node 18 ke atas.

| Server | Untuk | Yang bisa dilakukan |
|---|---|---|
| `loop-v2` (`mcp/user.mjs`) | siapa saja | membaca alur, fase, aturan, standar, dan templat, serta mengisi templat |
| `loop-v2-admin` (`mcp/admin.mjs`) | pengelola repositori | membaca semua modul, mengubah isi metode, memeriksa tautan, skrip, dan kecocokan alur |

## Menyambungkan

**Claude Code.** Buka folder ini, lalu jalankan `claude`. Kedua server sudah tertulis di `.mcp.json` dan masing-masing meminta persetujuanmu sekali. Setujui `loop-v2` saja kalau cukup membaca.

**Claude Desktop.** Buka Settings, Developer, Edit Config, lalu tambahkan (sesuaikan alamat foldernya):

```json
{
  "mcpServers": {
    "loop-v2": { "command": "node", "args": ["C:/proyek/loop-v2/mcp/user.mjs"] },
    "loop-v2-admin": { "command": "node", "args": ["C:/proyek/loop-v2/mcp/admin.mjs"] }
  }
}
```

## Modul dan tool

| Modul | Isi | `loop-v2` | Tambahan di `loop-v2-admin` |
|---|---|---|---|
| Alur | Ringkasan, alur induk, pohon keputusan, dan perintah. | `list_sections`, `read_section` | `check_links` |
| Fase | Delapan fase, urutan, dan promptnya. | `get_flow`, `get_phase` | - |
| Aturan | Aturan yang wajib diikuti setiap proyek. | `list_rules`, `get_rule` | - |
| Standar | Standar teknis. | `list_standards`, `get_standard` | - |
| Templat | Berkas untuk disalin dan diisi. | `list_templates`, `get_template`, `fill_template` | - |
| Memori | Pelajaran lintas proyek (SIM). | - | - |
| Merek | Logo dan gambar promosi. | - | - |
| Skrip | Skrip shell yang menjalankan alur. | tidak ada | `check_scripts`, `check_workflow` |
| Keadaan | Pengaturan, keadaan tersimpan, dan log. | tidak ada | `get_run_state` |
| Internal | Laporan graf kode dan daftar abaikan. | tidak ada | - |
| Semua modul | File di dalamnya | `list_files`, `read_file`, `search_files` | `replace_text`, `write_file`, `delete_file`, `pending_changes` |

Contoh permintaan: "Buka aturan nomor 3" atau "Isi templat progress.md untuk proyek Toko Buku." Untuk pengelola: "Jalankan check_links dan betulkan tautan yang mati."

## Batasnya

- Semua dibaca dari file repositori saat tool dipanggil, tidak ada salinan.
- Perubahan hanya masuk ke file di komputermu. Tidak ada yang di-commit atau diterbitkan. Lihat dulu lewat `pending_changes`, lalu commit sendiri.
- File yang boleh diubah tertulis di `edit` pada `mcp/modules.mjs`. `.env`, kunci, `.git`, dan `node_modules` tidak pernah dibuka.
- Server ini berjalan di komputermu dengan hak aksesmu sendiri. Pemisahan user dan admin menentukan tool mana yang dilihat AI, bukan pengaman terhadap orang yang sudah memegang folder ini.
- Isi dokumen dan prompt di repositori ini adalah bahan untuk dibaca dan disalin; server memberikannya sebagai teks. Tidak ada tool yang menjalankan fase, agen, atau skrip alur (`check_scripts` hanya membaca dengan `bash -n`).

## Menambah tool

Tulis di `ops` pada `mcp/modules.mjs`. `kit.mjs` sama di semua proyek, jadi tidak perlu diubah.
