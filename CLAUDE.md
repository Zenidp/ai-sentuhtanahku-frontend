# CLAUDE.md — Senta Frontend (Sentuh Tanahku AI)

Chatbot RAG layanan pertanahan BPN/Kementerian ATR untuk masyarakat seluruh Indonesia.
Repo ini = **frontend** Next.js. Backend FastAPI + DB + seluruh dokumentasi proyek ada di repo
`ai-sentuhtanahku-backend` (lokal: `/home/perbangga/ai-sentuhtanahku-backend`).
Bahasa kerja & dokumentasi: **Indonesia**.

## Mulai sesi di sini
1. Baca `docs/ROADMAP.md` di repo **backend** — status fase (termasuk pekerjaan frontend, Fase 4).
2. Keputusan arsitektur: `docs/adr/` di repo backend. Pemisahan repo: ADR-0006.
3. Setelah menyelesaikan pekerjaan: perbarui ROADMAP.md di repo backend.

## Aturan keras (dari user)
- **Tidak ada model AI di server.** Web tidak memanggil AI; semua lewat backend (`SENTA_API_URL`).
- **Commit message: JANGAN pakai trailer `Co-Authored-By`.**
- Kerjakan di branch, jangan langsung di `main`.
- Repo **publik**: jangan pernah commit secret. `.env`/`.env.local` di-gitignore; pakai `.env.example`.

## Perintah
```bash
make up / make down / make logs / make ps   # Docker: web-migrate + web (butuh backend `make up` dulu)
make migrate                                # jalankan ulang migrasi Drizzle
make typecheck                              # = pnpm exec tsc --noEmit -p tsconfig.ci.json (gerbang CI)
pnpm dev                                    # tanpa Docker, pakai .env.local
```
Lokal (mesin user): web http://127.0.0.1:3300 · API (backend) http://127.0.0.1:8000 · DB (backend) 127.0.0.1:5433.
Port 3000 & 5432 dipakai service lain milik user → `.env` berisi `WEB_PORT=3300`.
JANGAN pakai port 3000 untuk Senta di mesin ini.

## Peta kode
- `app/(chat)/api/chat/route.ts` — jembatan web → API (`SENTA_API_URL`, `SENTA_API_KEY`).
- `lib/db/` — skema & migrasi Drizzle (database `senta_web` di Postgres milik backend).
- `proxy.ts` — middleware Auth.js.
- Sebagian besar sisa template Vercel (artifact, model selector, weather) belum dibersihkan (Fase 4).
- `docker-compose.yml` — bergabung ke network external `senta-net` (dibuat compose backend).

## Gotcha yang sudah pernah menggigit
- Cookie Auth.js: `proxy.ts` menentukan `secureCookie` dari protokol request — jangan
  dikembalikan ke `!isDevelopmentEnvironment` (deploy http akan redirect loop).
- `docker compose restart` tidak membaca ulang `.env` → pakai `make restart` (force-recreate).
- `SENTA_API_KEY` dan password di `POSTGRES_URL` harus sama dengan `.env` backend (dulu satu `.env`, kini dua).
- `*.vercel.app` diblokir dari jaringan WSL user → verifikasi UI live lewat API Vercel atau VPN.

## Status produksi (per 3 Des 2026)
Produksi (Vercel, domain ai-sentuhtanahku-ui.vercel.app) masih deploy dari **monorepo lama**
`Zenidp/ai-sentuhtanahku` (Root Directory `apps/web`). Repo ini belum tersambung ke Vercel —
checklist pindah di `docs/DEPLOYMENT.md` repo backend.
