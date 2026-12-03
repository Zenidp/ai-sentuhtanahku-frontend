# 🏛️ Sentuh Tanahku AI — Senta · Frontend

> Antarmuka chat untuk **Senta**, asisten virtual layanan pertanahan BPN.

| Repo | Teknologi |
|---|---|
| **`ai-sentuhtanahku-frontend`** (repo ini) | Next.js 16 · React 19 · Auth.js · Drizzle · Tailwind |
| [`ai-sentuhtanahku-backend`](https://github.com/Zenidp/ai-sentuhtanahku-backend) | FastAPI · Postgres + pgvector · Gemini embedding · fallback chain LLM gratis |

Web **tidak memanggil AI sama sekali**: pertanyaan diteruskan ke backend (`SENTA_API_URL`,
header `X-API-Key`), lalu jawaban disimpan di database `senta_web`. Dokumentasi proyek
(ROADMAP, ADR, arsitektur, deployment) ada di
[repo backend → docs/](https://github.com/Zenidp/ai-sentuhtanahku-backend/tree/main/docs).

## 🚀 Menjalankan (Docker, disarankan)

Database Postgres dan API ada di repo backend. **Jalankan backend dulu** (`make up` di sana),
karena frontend bergabung ke network Docker `senta-net` milik backend.

```bash
cp .env.example .env   # AUTH_SECRET, POSTGRES_URL (password = backend), SENTA_API_KEY (= backend)
make up                # migrasi Drizzle otomatis, lalu web jalan
```

- Web: http://localhost:3000 (atau `WEB_PORT`)
- Daftar perintah: `make help`
- Update: `git pull && make up` (hanya web yang dibangun ulang)

## 💻 Tanpa Docker

```bash
pnpm install
cp .env.example .env.local   # ganti host: db → 127.0.0.1:<DB_PORT backend>, api → 127.0.0.1:8000
pnpm db:migrate
pnpm dev                     # http://localhost:3000
```

## 📋 Scripts

```bash
pnpm dev          # Development server (Turbopack)
pnpm build        # Build production
pnpm db:migrate   # Migrasi database
pnpm db:studio    # Drizzle Studio GUI
pnpm test         # Playwright E2E tests
pnpm lint         # Linting (advisory di CI)
make typecheck    # tsc dengan tsconfig.ci.json (gerbang CI)
```

## 🚢 Deploy ke Vercel

Framework Next.js, Root Directory kosong (root repo). Env: `AUTH_SECRET`, `POSTGRES_URL`,
`SENTA_API_URL`, `SENTA_API_KEY`, opsional `REDIS_URL`/`BLOB_READ_WRITE_TOKEN`.
Checklist perpindahan dari monorepo lama: `docs/DEPLOYMENT.md` di repo backend.

Live (produksi lama): **https://ai-sentuhtanahku-ui.vercel.app**

## 📄 Lisensi

[Apache License 2.0](LICENSE). Diturunkan dari [vercel/ai-chatbot](https://github.com/vercel/ai-chatbot) (Apache 2.0).
