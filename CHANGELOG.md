# Changelog

## [2.3.0] - Satu tiket per modul untuk temuan massal

Temuan yang menumpuk (ratusan sampai ribuan) dikerjakan per fitur/modul dalam satu tiket, bukan satu tiket per temuan: menghindari PR conflict serta antrean code review dan security review, memangkas waktu penyelesaian sekitar 30–100×.

### Added
- Aturan #27 **Satu Tiket per Modul untuk Temuan Massal** di `RULES-OF-THE-GAME.md` (+ item di Checklist Sebelum Deploy)
- `phases/05-AUDIT.md`: checklist Temuan Massal → Satu Tiket per Modul

### Catatan
- Nomor Aturan #26 dan versi 2.2.0 dicadangkan untuk Delusional Prompting yang sedang disiapkan.

## [2.2.0] - Delusional Prompting

Ambisius soal target, ilmiah soal hasil: target ditulis sebagai target ekstrem berangka + skala nyata + invarian, lalu dibuktikan dengan cara yang tidak bisa diakali.

### Added
- `standards/DELUSIONAL-PROMPTING.md` — rumus, pola baku DP-01..04, kapan dipakai, urutan aman DP-04 → DP-02 → DP-01, pagar PG-01..10, brief reviewer independen, property test merah-sebelum-hijau, evaluasi aturan, checklist DL-01..06
- `scripts/dp-guard.sh` — pemeriksa otomatis: gagal bila file test dihapus, ada `skip`/`only` baru, jumlah assertion turun, atau snapshot berubah; baris assertion yang diubah ditandai untuk direview
- Aturan #26 **Delusional Prompting** di `RULES-OF-THE-GAME.md` (+ item di kedua checklist)
- Seksi **🚀 Target Delusional** di `phases/01..07-*.md` dan langkah *Delusional prompting* di `orchestrator/phase-prompts/01..07`

### Catatan
- Memakai nomor Aturan dan versi yang dicadangkan di 2.3.0; `workflowVersion` tetap `2.3.0`.

## [2.1.0] - Self-Improvement Memory

Loop V2 sekarang belajar dari pengalaman lintas proyek. Diadaptasi (versi ringan) dari *Self-Improvement Memory* — Google Cloud AI × Penn State, [arXiv 2611.18856](https://arxiv.org/abs/2611.18856).

### Added
- `memory/SIM.md` — masalah berulang (`P-xxx`) → attempt → **prediksi (ditulis sebelum)** → hasil → vonis → bukti → model/agent. Mulai kosong.
- `memory/README.md` — aturan menulis, vonis, status, promosi ke aturan permanen (wajib approval user), perawatan, template
- Aturan #25 **Self-Improvement Memory** di `RULES-OF-THE-GAME.md`
- Seksi **Recall & Reflect** di fase 01, 03, 04, 05; perawatan SIM di fase 07
- Langkah Recall/Reflect/SIM upkeep di prompt fase 01, 03, 04, 05, 07
- `scripts/phase-runner.sh`: `LOOP_HOME` (lokasi kanonik SIM), disubstitusi ke prompt fase
- Blok `memory` di `templates/taskflow-config.json`

### Changed
- Tabel *Issue & Blocker* (`templates/progress.md`, `FLOW.md`): kolom Root cause, Prediksi perbaikan, Hasil, dan SIM
- Error recovery di `FLOW.md`: cocokkan root cause dengan SIM sebelum fix; retry yang gagal tetap dicatat

## [2.0.0] - 2026-07-24

### Added
- JSON-based state persistence system (.taskflow/state.json)
- Wait/resume capability for human approval gates
- Sub-agent orchestration per phase
- State recovery on interruption
- New orchestrator scripts:
  - `scripts/state.sh` — state manager
  - `scripts/phase-runner.sh` — phase executor
  - `scripts/wait-for-approval.sh` — approval waiter
  - `scripts/resume.sh` — checkpoint resume
  - `scripts/run-flow.sh` — main orchestrator
- Structured logging (logs/ directory)
- TaskFlow configuration template
- Phase prompts for Claude Code per phase

### Preserved (from V1)
- All 8 phase documents (phases/*.md)
- All 5 standard documents (standards/*.md)
- Templates: progress.md, user_requirement.md, loop.md
- Documentation: RULES-OF-THE-GAME.md, CLI.md, DECISION-TREE.md, SKILL.md, FLOW.md, TEMPLATE-ARCHITECTURE.md
