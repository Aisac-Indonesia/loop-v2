# Changelog

## [2.2.0] - Delusional Prompting

Setiap target ditulis dalam bentuk paling ambisius yang masih bisa diukur: target ekstrem berangka + skala nyata + invarian.

### Added
- `standards/DELUSIONAL-PROMPTING.md` — rumus, pola baku DP-01..04, penerapan per fase, **pagar PG-01..10** (anti-curang: test tidak boleh dilonggarkan, ukur dengan cara sama, tanpa jalan pintas benchmark, hapus kode hanya yang aman, izin user untuk perubahan besar, revert bila invarian merah, batas usaha), property test, checklist DL-01..07
- DP-01, DP-02, DP-04 **wajib**; DP-03 **anjuran** di dalam lingkup yang disetujui user
- Aturan #26 **Delusional Prompting** di `RULES-OF-THE-GAME.md` (+ item di kedua checklist)
- Seksi **🚀 Target Delusional** di `phases/01..07-*.md`
- Langkah *Delusional prompting* di prompt fase `orchestrator/phase-prompts/01..07`

### Changed
- `workflowVersion` → `2.2.0`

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
