# Perintah harian Senta FRONTEND (web). Jalankan `make` atau `make help` untuk daftar.
# Backend (repo ai-sentuhtanahku-backend) harus sudah `make up` lebih dulu.
.DEFAULT_GOAL := help
COMPOSE := docker compose

.PHONY: help up down restart build logs ps migrate typecheck health

help: ## Tampilkan daftar perintah
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

up: ## Build & jalankan web (migrasi DB otomatis lebih dulu)
	@docker network inspect senta-net >/dev/null 2>&1 || (echo "❌ network senta-net tidak ada — jalankan 'make up' di repo backend dulu" && exit 1)
	$(COMPOSE) up -d --build

down: ## Hentikan web (DB & API di backend tidak tersentuh)
	$(COMPOSE) down

restart: ## Muat ulang web (setelah edit .env)
	@# `compose restart` TIDAK membaca ulang .env → container dibuat ulang.
	$(COMPOSE) up -d --force-recreate --no-deps web

build: ## Build ulang image tanpa menjalankan
	$(COMPOSE) build

logs: ## Ikuti log web (Ctrl+C untuk keluar)
	$(COMPOSE) logs -f --tail=100

ps: ## Status service
	$(COMPOSE) ps -a

migrate: ## Jalankan ulang migrasi Drizzle
	$(COMPOSE) run --rm web-migrate

typecheck: ## Typecheck TypeScript (butuh node_modules: pnpm install)
	pnpm exec tsc --noEmit -p tsconfig.ci.json

health: ## Cek web hidup
	@curl -fsS http://127.0.0.1:$${WEB_PORT:-3000}/ping && echo
