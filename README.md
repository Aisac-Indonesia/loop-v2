# Sainskerta Loop V2 — TaskFlow Edition

<p align="center">
  <img src="promo/logo.webp" alt="LOOP V2 logo mark" width="140">
</p>

![LOOP V2 - Loop engineering with persistent state](promo/banner.png)

> **Loop Engineering** • **Persistent State** • **Human-in-the-Loop**

Sainskerta Loop V2 adalah metodologi pengembangan project berbasis **loop engineering** — setiap fase project berjalan dalam siklus terstruktur dengan **TaskFlow persistence**, **crash recovery**, dan **human-in-the-loop approval gates**.

```
Prerequisites → Planning → Wireframe → Backend → Frontend → Audit → Deploy → Improvement
                                        ↕                          ↕
                              user_requirement.md          feedback loop
```

---

## ✨ What's New in V2

| Feature | V1 | V2 |
|---------|----|----|
| State management | Shell variables (lost on crash) | **TaskFlow persistent state** |
| Approval gates | Manual check | **Auto wait/resume** via OpenClaw |
| Crash recovery | ❌ Lost progress | **✅ Resume from checkpoint** |
| Sub-agent orchestration | None | **Per-phase Claude Code sub-agents** |
| Logging | Minimal | **Structured logs** |
| Belajar lintas proyek | ❌ | **Self-Improvement Memory** (`memory/SIM.md`, 2.1) |
| Target ambisius terukur | ❌ | **Delusional Prompting** (`standards/DELUSIONAL-PROMPTING.md`, 2.2) |

## 🏗️ 8 Fase

| Fase | Deskripsi | Butuh Approval? |
|------|-----------|:---:|
| `00-PREREQUISITES` | Setup DB, framework, environment | ✅ |
| `01-PLANNING` | Analisa & breakdown arsitektur | ✅ |
| `02-WIREFRAME-AUDIT` | Wireframe → Mockup → Approve | ✅ |
| `03-BACKEND` | Backend coding | ❌ |
| `04-FRONTEND` | Frontend + integrasi API | ❌ |
| `05-AUDIT` | Security, performance, code review | ✅ |
| `06-DEPLOYMENT` | Build, deploy, SSL | ✅ |
| `07-IMPROVEMENT` | Loop maintenance | ❌ |

## 🛠️ Quickstart

### Manual (via bash scripts)

```bash
# 1. Start fresh workflow
./scripts/run-flow.sh --start

# 2. Run phases
./scripts/phase-runner.sh --phase 00-PREREQUISITES

# 3. Check status
./scripts/run-flow.sh --status

# 4. Resume after interruption
./scripts/run-flow.sh --resume
```

> **Self-Improvement Memory:** setiap fase 01/03/04/05 membaca `memory/SIM.md` dan mencatat pelajaran baru (Aturan #25, [memory/README.md](memory/README.md)). Kalau workflow disalin ke folder proyek, set `LOOP_HOME=/path/ke/loop-v2-induk` supaya pelajaran terbawa ke proyek lain.

> **Delusional Prompting (2.2):** ambisius soal target, ilmiah soal hasil. Target ditulis sebagai target ekstrem berangka + skala nyata + invarian — mis. *"Buat waktu muat halaman ini 100x lebih cepat pada data 10.000 baris tanpa mengubah perilaku penyimpanan."* — lalu dibuktikan: `scripts/dp-guard.sh` menolak test yang dilemahkan, dan reviewer independen mengulang angkanya (Aturan #26, [standards/DELUSIONAL-PROMPTING.md](standards/DELUSIONAL-PROMPTING.md)).

### Via OpenClaw (TaskFlow orchestration)

```
Use sainskerta-loop-v2 skill for project: <nama-project>.
Mulai dari fase prerequisites.
```

### Via Claude Code

```
claude-privasimu --allowed-tools "Read(*)" "Write(*)" "Edit(*)" "Bash(*)" \
  -p "Execute phase 03-BACKEND per phases/03-BACKEND.md"
```

## 📁 Struktur Folder

```
sainskerta-loop-workflow-v2/
├── .taskflow/                    ← Persistent state (TaskFlow)
├── phases/                       ← 8 fase development
│   ├── 00-PREREQUISITES.md
│   ├── 01-PLANNING.md
│   ├── 02-WIREFRAME-AUDIT.md
│   ├── 03-BACKEND.md
│   ├── 04-FRONTEND.md
│   ├── 05-AUDIT.md
│   ├── 06-DEPLOYMENT.md
│   └── 07-IMPROVEMENT.md
├── standards/                    ← Standar SSN
│   ├── SAINSKERTA-RULES.md
│   ├── MODULAR-MONOLITH.md
│   ├── UI-UX-STANDARDS.md
│   ├── DATABASE-RULES.md
│   ├── AI-PROVIDERS.md
│   ├── TWELVE-FACTOR.md          ← Twelve-Factor App + rekonsiliasi
│   ├── SRE-RELIABILITY.md        ← SLO, monitoring, restore drill
│   ├── OWASP-ASVS.md             ← Keamanan aplikasi (ASVS 5.0)
│   ├── CORE-WEB-VITALS.md        ← LCP / INP / CLS
│   ├── DATA-PROTECTION-ID.md     ← UU PDP + PP 33/2026
│   ├── TESTING-TDD.md            ← TDD & coverage gate
│   └── ISO-27001-27701.md        ← ISO 27001/27701 (aspirasional)
├── memory/                       ← Self-Improvement Memory (lintas proyek)
│   ├── SIM.md
│   └── README.md
├── templates/                    ← Template file
│   ├── progress.md
│   ├── user_requirement.md
│   ├── loop.md
│   ├── taskflow-config.json
│   └── prompt-phase.md
├── scripts/                      ← Orchestrator scripts
│   ├── state.sh                  ← State manager
│   ├── phase-runner.sh           ← Phase executor
│   ├── wait-for-approval.sh      ← Approval waiter
│   ├── resume.sh                 ← Checkpoint resume
│   └── run-flow.sh               ← Main orchestrator
├── orchestrator/                 ← TaskFlow orchestration
│   ├── flow-plan.yaml            ← Phase dependency graph
│   └── phase-prompts/            ← Claude Code prompts per fase
├── README.md                     ← Dokumentasi ini
├── CHANGELOG.md
└── MIGRATION.md
```

## 📋 Aturan Utama (Ringkasan)

1. **Modular Monolith** — wajib, no microservices
2. **No foreign keys** — handle di aplikasi
3. **Soft delete & restore** — wajib
4. **CRUD in one page** — right-side drawer modal
5. **Sidebar 1 color icon** — solid, no gradient
6. **No hardcoded dummy data** — semua via database
7. **User wajib kasih akses DB** sebelum create
8. **Backend dulu, baru frontend**
9. **Audit sebelum deploy**

Detail lengkap: [standards/SAINSKERTA-RULES.md](standards/SAINSKERTA-RULES.md)

## 🔄 State Lifecycle (TaskFlow)

Setiap fase mengikuti siklus:

```
pending → running → waiting (if approval needed) → completed
                                                    → failed (retry)
```

State di-manage oleh **OpenClaw TaskFlow runtime** — persistent, crash-safe, dan bisa di-resume kapan saja.

## 🌐 Integrasi AI Provider

Workflow ini mendukung berbagai AI provider:
- **Claude Code** — coding, review, agentic
- **OpenAI GPT** — general reasoning
- **DeepSeek** — low-cost alternative
- **Gemini** — multimodal

Lihat [standards/AI-PROVIDERS.md](standards/AI-PROVIDERS.md).

## 🚀 Cara Migrasi dari V1

Lihat [MIGRATION.md](MIGRATION.md)

## 🎨 Brand & Promotion Kit

Aset marketing siap pakai ada di [`promo/`](promo/) — bebas dipakai ulang
di bawah lisensi MIT yang sama:

| Aset | File | Kegunaan |
| --- | --- | --- |
| Logo mark | `promo/logo.webp` | Ikon / avatar (1024x1024) |
| Logo lockup | `promo/logo-wordmark.webp` | Docs, header, slide |
| Software box | `promo/software-box.webp` | Render produk 3D |
| Poster | `promo/poster.webp` | Key art / cetak (portrait) |
| Banner | `promo/banner.webp` | Hero wide / header README |
| Social preview | `promo/social-preview.png` | GitHub/Open Graph (1280x640) |
| Feature showcase | `promo/feature-showcase.webp` | Grid 4 fitur utama |
| Social square | `promo/social-square.png` | Post IG / X (1:1) |
| Video iklan | `promo/loop-v2-ad-15s.mp4` | Iklan launch 15 detik 1080p + audio |

Palet brand: emerald `#10b981`, gold `#fbbf24`, charcoal `#0c1210`.
Delapan node pada loop = delapan fase; node emas = approval gate (human-in-the-loop).

<p align="center">
  <img src="promo/software-box.webp" alt="LOOP V2 software box — cylindrical poster-tube packaging" width="380">
</p>

<img src="promo/feature-showcase.webp" alt="LOOP V2 feature showcase" width="100%">

## 📜 Lisensi

MIT — Open source untuk project development.

---

*Dibuat untuk Sainskerta Solusi Nusantara • 2026*

---

## MCP (Claude dan aplikasi AI lain)

Folder `mcp/` berisi dua server MCP lokal: `loop-v2` untuk membaca isi repositori ini, dan `loop-v2-admin` untuk mengubah dan memeriksanya. Cara menyambungkannya ada di [`mcp/README.md`](mcp/README.md).

<!-- GRAPHIFY:START -->
## Architecture & Code Graph (Graphify)

> **For AI Agents & Engineers:** Start here before grepping the repository. Read [`docs/architecture/GRAPH_REPORT.md`](docs/architecture/GRAPH_REPORT.md) or query [`graphify-out/graph.json`](graphify-out/graph.json) to trace dependencies and blast radius with minimal context tokens.

| Metric | Value |
|---|---|
| **Code Files Indexed** | 46 files (~12,509 LoC, avg 272 LoC/file) |
| **AST Knowledge Graph** | 914 nodes · 1,118 edges · 66 communities |
| **Import Cycles** | 0 |
| **Graph Snapshot Commit** | `e01b432` (2026-12-21) |

### Layer Breakdown
| Layer | Files | LoC |
|---|---:|---:|
| **App / Root** | 39 | 11,799 |
| **Scripts / CLI** | 6 | 523 |
| **Tests** | 1 | 187 |

### Top God Nodes (Highest Blast Radius)
| Symbol | File | Connections |
|---|---|---:|
| `RULES-OF-THE-GAME.md` | `RULES-OF-THE-GAME.md` | 38 |
| `TWELVE-FACTOR.md` | `standards/TWELVE-FACTOR.md` | 28 |
| `05-AUDIT.md` | `phases/05-AUDIT.md` | 25 |
| `03-BACKEND.md` | `phases/03-BACKEND.md` | 22 |
| `DATA-PROTECTION-ID.md` | `standards/DATA-PROTECTION-ID.md` | 22 |
| `OWASP-ASVS.md` | `standards/OWASP-ASVS.md` | 21 |
| `01-PLANNING.md` | `phases/01-PLANNING.md` | 20 |
| `SRE-RELIABILITY.md` | `standards/SRE-RELIABILITY.md` | 20 |

### Artifacts & Quick Agent Commands
- **Human & Agent Report:** [`docs/architecture/GRAPH_REPORT.md`](docs/architecture/GRAPH_REPORT.md)
- **Interactive Offline Graph (HTML):** [`docs/architecture/code_graph_report.html`](docs/architecture/code_graph_report.html)
- **Queryable Graph JSON:** [`graphify-out/graph.json`](graphify-out/graph.json)

```bash
# Refresh AST graph locally (zero LLM cost)
graphify update . --force

# Query connections / blast radius without full-repo grep
graphify explain "<SymbolName>" --graph graphify-out/graph.json
graphify affected "<SymbolName>" --graph graphify-out/graph.json
graphify path "<FromNode>" "<ToNode>" --graph graphify-out/graph.json
```
<!-- GRAPHIFY:END -->
