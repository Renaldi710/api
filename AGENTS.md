# 🚀 Roadmap & Planning: REST API Go Fiber v3

> **Project:** `github.com/Renaldi710/api`
> **Tech Stack:** Go 1.26 • Fiber v3.3.0 • PostgreSQL • Docker
> **Prepared by:** Tech Lead — Senior Backend Engineer

---

## 📋 Gambaran Besar (Overview)

```mermaid
graph LR
    P1["🏗️ Phase 1\nSetup & Foundation"]
    P2["📐 Phase 2\nArchitecture & CRUD"]
    P3["🗄️ Phase 3\nDatabase Integration"]
    P4["🔒 Phase 4\nSecurity & Middleware"]
    P5["🧪 Phase 5\nTesting & Documentation"]
    P6["🚢 Phase 6\nCI/CD & Deployment"]

    P1 --> P2 --> P3 --> P4 --> P5 --> P6
```

### Branch Strategy

```mermaid
gitGraph
    commit id: "init"
    branch develop
    checkout develop
    commit id: "setup"
    branch feature/project-structure
    commit id: "structure"
    checkout develop
    merge feature/project-structure
    branch feature/config-management
    commit id: "config"
    checkout develop
    merge feature/config-management
    branch feature/database-integration
    commit id: "db"
    checkout develop
    merge feature/database-integration
    checkout main
    merge develop tag: "v1.0.0"
```

| Branch | Fungsi |
|--------|--------|
| `main` | Production-ready code. Hanya menerima merge dari `develop` |
| `develop` | Integration branch. Semua feature branch di-merge kesini |
| `feature/*` | Branch per-issue/fitur. Dibuat dari `develop` |
| `hotfix/*` | Perbaikan kritis langsung dari `main` |

---

## 🏗️ PHASE 1: Project Setup & Foundation

> **Goal:** Menyiapkan fondasi project yang solid — struktur folder, konfigurasi, logging, dan development workflow yang proper.

---

### 📌 Issue #1: Setup Branch Strategy & Protect Main Branch

**Labels:** `setup`, `priority: critical`, `phase-1`
**Assignee:** @Renaldi710

#### Description
Sebelum ngoding apapun, kita harus setup branching strategy dulu bro. Ini fondasi dari seluruh workflow kita. Tanpa ini, development bakal chaos — trust me. Kita pakai **Git Flow** yang udah dimodifikasi supaya lebih lean.

#### Acceptance Criteria
- [ ] Branch `develop` sudah dibuat dari `main`
- [ ] Branch protection rule untuk `main` sudah aktif (require PR review)
- [ ] Semua anggota tim paham flow-nya

#### Git Commands
```bash
# Pastikan kita di main dan up-to-date
git checkout main
git pull origin main

# Buat branch develop
git checkout -b develop
git push -u origin develop
```

#### Setup Branch Protection (via GitHub CLI)
```bash
# Protect main branch — wajib PR, no direct push
gh api repos/Renaldi710/api/branches/main/protection \
  --method PUT \
  --field required_pull_request_reviews='{"required_approving_review_count":1}' \
  --field enforce_admins=true
```

#### PR Guide
> Tidak perlu PR untuk issue ini — ini setup awal langsung di `develop`.

---

### 📌 Issue #2: Project Structure & Folder Architecture

**Labels:** `setup`, `architecture`, `priority: critical`, `phase-1`
**Assignee:** @Renaldi710

#### Description
Kita bakal implement **Clean Architecture** dari awal. Kenapa? Karena kalau project udah gede, refactor itu mahal banget. Mending dari awal udah bener struktur-nya. Kita pakai pendekatan **Domain-Driven** yang umum di industri.

#### Target Folder Structure
```
api/
├── cmd/
│   └── server/
│       └── main.go              # Entry point aplikasi
├── internal/
│   ├── config/
│   │   └── config.go            # App configuration loader
│   ├── handler/                  # HTTP handlers (controller layer)
│   │   └── health_handler.go
│   ├── middleware/                # Custom Fiber middlewares
│   ├── model/                    # Domain models / entities
│   │   └── response.go          # Standard API response struct
│   ├── repository/               # Data access layer (DB queries)
│   ├── route/
│   │   └── route.go             # Route definitions
│   └── service/                  # Business logic layer
├── pkg/
│   └── utils/                    # Shared utilities (helpers, constants)
├── migrations/                   # Database migration files
├── docs/                         # API documentation
├── .env.example                  # Environment template
├── .gitignore
├── Makefile                      # Build & dev commands
├── go.mod
├── go.sum
└── README.md
```

#### Acceptance Criteria
- [ ] Seluruh folder sesuai struktur di atas sudah dibuat
- [ ] File `main.go` dipindahkan ke `cmd/server/main.go`
- [ ] File `.gitignore` untuk Go project sudah proper
- [ ] File `Makefile` dengan command dasar sudah dibuat
- [ ] File `.env.example` sudah dibuat
- [ ] File `README.md` diupdate dengan deskripsi project

#### Git Commands
```bash
# Buat feature branch dari develop
git checkout develop
git pull origin develop
git checkout -b feature/project-structure
```

#### Deliverables

**`.gitignore`**
```gitignore
# Binaries
*.exe
*.exe~
*.dll
*.so
*.dylib
bin/

# Test
*.test
*.out
coverage.html

# Environment
.env

# IDE
.idea/
.vscode/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Dependency
vendor/
tmp/
```

**`Makefile`**
```makefile
.PHONY: run build test clean

APP_NAME=api
BUILD_DIR=./bin

run:
	go run cmd/server/main.go

build:
	go build -o $(BUILD_DIR)/$(APP_NAME) cmd/server/main.go

test:
	go test ./... -v -cover

clean:
	rm -rf $(BUILD_DIR)
	go clean

tidy:
	go mod tidy

lint:
	golangci-lint run ./...
```

**`.env.example`**
```env
# Server
APP_PORT=3000
APP_ENV=development

# Database
DB_HOST=localhost
DB_PORT=5432
DB_USER=postgres
DB_PASSWORD=secret
DB_NAME=api_db
DB_SSLMODE=disable

# JWT
JWT_SECRET=your-super-secret-key-change-this
JWT_EXPIRE_HOURS=72
```

#### PR Guide
```bash
# Setelah semua file dibuat
git add .
git commit -m "feat: setup project structure with clean architecture"
git push -u origin feature/project-structure
```

**Buat PR via CLI:**
```bash
gh pr create \
  --base develop \
  --title "feat: Project Structure & Clean Architecture Setup" \
  --body "## Summary
- Implementasi folder structure berbasis Clean Architecture
- Setup .gitignore, Makefile, dan .env.example
- Pindahkan entry point ke cmd/server/main.go

## Checklist
- [x] Folder structure sesuai convention
- [x] Makefile berjalan dengan baik
- [x] .gitignore mencakup semua file yang perlu di-ignore
- [x] .env.example terdokumentasi"
```

---

### 📌 Issue #3: Configuration Management

**Labels:** `setup`, `config`, `priority: high`, `phase-1`
**Assignee:** @Renaldi710

#### Description
Kita butuh centralized config management yang bisa baca dari environment variable dan file `.env`. Ini penting banget supaya app kita **12-Factor App** compliant — artinya config nggak di-hardcode, tapi dari environment.

Kita pakai package `github.com/joho/godotenv` untuk load `.env` file dan `os` package untuk baca env vars.

#### Acceptance Criteria
- [ ] Struct `Config` berisi semua konfigurasi app (server, database, JWT)
- [ ] Function `LoadConfig()` bisa load dari `.env` dan environment variables
- [ ] Validasi: jika config kritis kosong, app harus panic/fatal dengan pesan yang jelas
- [ ] Config bersifat **immutable** setelah di-load (singleton pattern)

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/config-management
```

#### Implementation Hint
```go
// internal/config/config.go
package config

import (
    "log"
    "os"
    "strconv"

    "github.com/joho/godotenv"
)

type Config struct {
    Server   ServerConfig
    Database DatabaseConfig
    JWT      JWTConfig
}

type ServerConfig struct {
    Port string
    Env  string
}

type DatabaseConfig struct {
    Host     string
    Port     int
    User     string
    Password string
    DBName   string
    SSLMode  string
}

type JWTConfig struct {
    Secret      string
    ExpireHours int
}

func LoadConfig() *Config {
    // Load .env file (optional, won't error if not found)
    _ = godotenv.Load()

    return &Config{
        Server: ServerConfig{
            Port: getEnv("APP_PORT", "3000"),
            Env:  getEnv("APP_ENV", "development"),
        },
        Database: DatabaseConfig{
            Host:     getEnv("DB_HOST", "localhost"),
            Port:     getEnvAsInt("DB_PORT", 5432),
            User:     getEnv("DB_USER", "postgres"),
            Password: getEnv("DB_PASSWORD", ""),
            DBName:   getEnv("DB_NAME", "api_db"),
            SSLMode:  getEnv("DB_SSLMODE", "disable"),
        },
        JWT: JWTConfig{
            Secret:      getEnvRequired("JWT_SECRET"),
            ExpireHours: getEnvAsInt("JWT_EXPIRE_HOURS", 72),
        },
    }
}

func getEnv(key, fallback string) string {
    if val, ok := os.LookupEnv(key); ok {
        return val
    }
    return fallback
}

func getEnvRequired(key string) string {
    val, ok := os.LookupEnv(key)
    if !ok || val == "" {
        log.Fatalf("FATAL: environment variable %s is required but not set", key)
    }
    return val
}

func getEnvAsInt(key string, fallback int) int {
    valStr := getEnv(key, "")
    if val, err := strconv.Atoi(valStr); err == nil {
        return val
    }
    return fallback
}
```

#### PR Guide
```bash
git add .
git commit -m "feat: implement centralized config management"
git push -u origin feature/config-management
```

```bash
gh pr create \
  --base develop \
  --title "feat: Centralized Configuration Management" \
  --body "## Summary
- Implementasi config loader dari .env dan environment variables
- Support default values dan required validation
- Singleton pattern untuk immutable config

## Dependency Baru
- github.com/joho/godotenv

## Checklist
- [x] Config struct lengkap (server, db, jwt)
- [x] LoadConfig() berfungsi dengan baik
- [x] Required env validation bekerja
- [x] Default fallback values tersedia"
```

---

### 📌 Issue #4: Structured Logging Setup

**Labels:** `setup`, `logging`, `priority: high`, `phase-1`
**Assignee:** @Renaldi710

#### Description
Console `log.Println` itu nggak cukup buat production, bro. Kita butuh **structured logging** yang bisa output dalam format JSON supaya gampang di-parse sama tools kayak ELK Stack, Grafana Loki, atau DataDog.

Kita pakai `log/slog` (built-in Go 1.21+) — nggak perlu dependency external.

#### Acceptance Criteria
- [ ] Logger di-setup menggunakan `slog` dengan JSON handler untuk production
- [ ] Text handler untuk development (human-readable)
- [ ] Logger bisa di-inject ke handler/service via dependency injection
- [ ] Log level bisa diatur via environment variable

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/structured-logging
```

#### PR Guide
```bash
git add .
git commit -m "feat: setup structured logging with slog"
git push -u origin feature/structured-logging

gh pr create \
  --base develop \
  --title "feat: Structured Logging with slog" \
  --body "## Summary
- Setup slog dengan JSON handler (prod) dan Text handler (dev)
- Log level configurable via APP_ENV

## Checklist
- [x] JSON output untuk production
- [x] Human-readable output untuk development
- [x] Log level sesuai environment"
```

---

### 📌 Issue #5: Standard API Response & Error Handling

**Labels:** `setup`, `api-design`, `priority: high`, `phase-1`
**Assignee:** @Renaldi710

#### Description
Ini crucial banget. Semua response API kita HARUS konsisten. Nggak boleh ada endpoint yang return format beda-beda. Client (frontend/mobile) bakal nangis kalau format-nya nggak konsisten.

#### Standard Response Format
```json
// Success Response
{
    "success": true,
    "message": "Data retrieved successfully",
    "data": { ... },
    "meta": {
        "page": 1,
        "per_page": 10,
        "total": 100
    }
}

// Error Response
{
    "success": false,
    "message": "Validation failed",
    "errors": [
        {
            "field": "email",
            "message": "Email is required"
        }
    ]
}
```

#### Acceptance Criteria
- [ ] Struct `Response` dan `ErrorResponse` sudah dibuat di `internal/model/response.go`
- [ ] Helper functions: `SuccessResponse()`, `ErrorResponse()`, `PaginatedResponse()`
- [ ] Custom error types untuk HTTP errors (BadRequest, NotFound, Unauthorized, etc.)
- [ ] Global error handler middleware untuk Fiber
- [ ] Health check endpoint `/api/health` menggunakan format response ini

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/api-response-standard
```

#### Implementation Hint
```go
// internal/model/response.go
package model

type Response struct {
    Success bool        `json:"success"`
    Message string      `json:"message"`
    Data    interface{} `json:"data,omitempty"`
    Meta    *Meta       `json:"meta,omitempty"`
}

type Meta struct {
    Page    int   `json:"page"`
    PerPage int   `json:"per_page"`
    Total   int64 `json:"total"`
}

type ErrorDetail struct {
    Field   string `json:"field"`
    Message string `json:"message"`
}

type ErrorResponse struct {
    Success bool          `json:"success"`
    Message string        `json:"message"`
    Errors  []ErrorDetail `json:"errors,omitempty"`
}
```

#### PR Guide
```bash
git add .
git commit -m "feat: implement standard API response format and error handling"
git push -u origin feature/api-response-standard

gh pr create \
  --base develop \
  --title "feat: Standard API Response & Global Error Handling" \
  --body "## Summary
- Implementasi standard response format (success & error)
- Custom error types (BadRequest, NotFound, Unauthorized, etc.)
- Global error handler middleware
- Health check endpoint /api/health

## API Contract
Response selalu konsisten dengan format:
- success: boolean
- message: string
- data: object (optional)
- meta: pagination info (optional)
- errors: array of field errors (optional)

## Checklist
- [x] Response structs
- [x] Helper functions
- [x] Custom error types
- [x] Global error handler
- [x] Health check endpoint berfungsi"
```

---

## 📐 PHASE 2: Architecture & CRUD Foundation

> **Goal:** Implement Clean Architecture pattern secara nyata dengan satu domain (entity) lengkap sebagai "template" untuk domain-domain lainnya.

---

### 📌 Issue #6: Domain Model — Player Entity

**Labels:** `feature`, `domain`, `priority: high`, `phase-2`
**Assignee:** @Renaldi710

#### Description
Saatnya kita bikin domain pertama kita: **Player**. Ini bakal jadi blueprint buat semua domain lain kedepannya. Kita bikin entity-nya dulu, lengkap dengan DTO (Data Transfer Object) untuk request/response.

Kenapa pakai DTO? Karena kita nggak mau expose model database langsung ke client. Separation of concerns, bro.

#### Acceptance Criteria
- [ ] Player entity di `internal/model/player.go`
- [ ] Request DTOs: `CreatePlayerRequest`, `UpdatePlayerRequest`
- [ ] Response DTO: `PlayerResponse`
- [ ] Validation tags menggunakan `go-playground/validator`

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/player-domain
```

#### Implementation Hint
```go
// internal/model/player.go
package model

import "time"

// Entity (representasi database)
type Player struct {
    ID        int64     `json:"id"`
    Name      string    `json:"name"`
    Email     string    `json:"email"`
    Position  string    `json:"position"`
    Number    int       `json:"number"`
    CreatedAt time.Time `json:"created_at"`
    UpdatedAt time.Time `json:"updated_at"`
}

// Request DTOs
type CreatePlayerRequest struct {
    Name     string `json:"name" validate:"required,min=2,max=100"`
    Email    string `json:"email" validate:"required,email"`
    Position string `json:"position" validate:"required,oneof=GK DF MF FW"`
    Number   int    `json:"number" validate:"required,min=1,max=99"`
}

type UpdatePlayerRequest struct {
    Name     string `json:"name" validate:"omitempty,min=2,max=100"`
    Email    string `json:"email" validate:"omitempty,email"`
    Position string `json:"position" validate:"omitempty,oneof=GK DF MF FW"`
    Number   int    `json:"number" validate:"omitempty,min=1,max=99"`
}

// Response DTO
type PlayerResponse struct {
    ID        int64  `json:"id"`
    Name      string `json:"name"`
    Email     string `json:"email"`
    Position  string `json:"position"`
    Number    int    `json:"number"`
    CreatedAt string `json:"created_at"`
    UpdatedAt string `json:"updated_at"`
}
```

#### PR Guide
```bash
git add .
git commit -m "feat: define Player domain model with DTOs and validation"
git push -u origin feature/player-domain

gh pr create \
  --base develop \
  --title "feat: Player Domain Model & DTOs" \
  --body "## Summary
- Player entity struct
- Request DTOs dengan validation tags
- Response DTO untuk API output

## Checklist
- [x] Entity fields sesuai kebutuhan
- [x] Validation rules appropriate
- [x] DTO separation dari entity"
```

---

### 📌 Issue #7: Repository Layer — Player Repository (Interface + In-Memory)

**Labels:** `feature`, `repository`, `priority: high`, `phase-2`
**Assignee:** @Renaldi710

#### Description
Kita bikin repository layer dulu pakai **in-memory storage** (slice/map). "Lho, kenapa nggak langsung database?" — karena kita mau pastiin architecture-nya bener dulu. Database itu detail implementasi, bisa diganti kapan aja selama interface-nya sama. Ini prinsip **Dependency Inversion** dari SOLID.

#### Acceptance Criteria
- [ ] Interface `PlayerRepository` didefinisikan di `internal/repository/player_repository.go`
- [ ] Implementasi in-memory di `internal/repository/player_repository_memory.go`
- [ ] CRUD operations: Create, FindAll, FindByID, Update, Delete
- [ ] Thread-safe menggunakan `sync.RWMutex`

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/player-repository
```

#### Implementation Hint
```go
// internal/repository/player_repository.go
package repository

import "github.com/Renaldi710/api/internal/model"

type PlayerRepository interface {
    Create(player *model.Player) error
    FindAll(page, perPage int) ([]model.Player, int64, error)
    FindByID(id int64) (*model.Player, error)
    Update(player *model.Player) error
    Delete(id int64) error
    FindByEmail(email string) (*model.Player, error)
}
```

#### PR Guide
```bash
git add .
git commit -m "feat: implement player repository interface and in-memory storage"
git push -u origin feature/player-repository

gh pr create \
  --base develop \
  --title "feat: Player Repository Layer (Interface + In-Memory)" \
  --body "## Summary
- PlayerRepository interface dengan kontrak CRUD
- In-memory implementation (thread-safe)
- Siap untuk di-swap ke database implementation nanti

## Design Decision
In-memory dulu untuk validasi architecture. DB implementation menyusul di Phase 3.

## Checklist
- [x] Interface defined
- [x] In-memory implementation
- [x] Thread-safe (sync.RWMutex)
- [x] All CRUD operations work"
```

---

### 📌 Issue #8: Service Layer — Player Service (Business Logic)

**Labels:** `feature`, `service`, `priority: high`, `phase-2`
**Assignee:** @Renaldi710

#### Description
Service layer adalah tempat semua **business logic** tinggal. Handler nggak boleh pegang logic — dia cuma terima request, validasi input dasar, terus lempar ke service. Service yang decide mau ngapain.

#### Acceptance Criteria
- [ ] Interface `PlayerService` di `internal/service/player_service.go`
- [ ] Implementasi `playerService` struct
- [ ] Business rules: email harus unik, nomor punggung harus unik
- [ ] Mapping antara entity ↔ DTO dilakukan di service layer
- [ ] Proper error handling dengan custom error types

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/player-service
```

#### PR Guide
```bash
git add .
git commit -m "feat: implement player service with business logic"
git push -u origin feature/player-service

gh pr create \
  --base develop \
  --title "feat: Player Service Layer (Business Logic)" \
  --body "## Summary
- PlayerService interface dan implementasi
- Business rules: unique email & jersey number
- DTO ↔ Entity mapping
- Custom error handling

## Checklist
- [x] Service interface defined
- [x] Business rules implemented
- [x] DTO mapping
- [x] Error handling proper"
```

---

### 📌 Issue #9: Handler Layer — Player HTTP Handlers

**Labels:** `feature`, `handler`, `priority: high`, `phase-2`
**Assignee:** @Renaldi710

#### Description
Handler (atau controller di MVC) adalah layer yang ngomong sama HTTP. Dia terima request dari Fiber, parse body/params, validasi input, terus panggil service. Setelah dapet result, dia format jadi response.

#### Endpoints
| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/api/v1/players` | Create new player |
| `GET` | `/api/v1/players` | Get all players (paginated) |
| `GET` | `/api/v1/players/:id` | Get player by ID |
| `PUT` | `/api/v1/players/:id` | Update player |
| `DELETE` | `/api/v1/players/:id` | Delete player |

#### Acceptance Criteria
- [ ] Semua endpoint di atas berfungsi
- [ ] Request body validation menggunakan `go-playground/validator`
- [ ] Response menggunakan standard format dari Issue #5
- [ ] Pagination query params: `?page=1&per_page=10`
- [ ] Proper HTTP status codes (201 Created, 404 Not Found, etc.)

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/player-handler
```

#### PR Guide
```bash
git add .
git commit -m "feat: implement player HTTP handlers with full CRUD"
git push -u origin feature/player-handler

gh pr create \
  --base develop \
  --title "feat: Player HTTP Handlers (Full CRUD)" \
  --body "## Summary
- 5 endpoints CRUD untuk Player domain
- Request validation
- Standard response format
- Pagination support

## Endpoints
- POST /api/v1/players
- GET /api/v1/players
- GET /api/v1/players/:id
- PUT /api/v1/players/:id
- DELETE /api/v1/players/:id

## Checklist
- [x] All endpoints working
- [x] Validation working
- [x] Proper HTTP status codes
- [x] Pagination implemented"
```

---

### 📌 Issue #10: Route Registration & Dependency Injection

**Labels:** `feature`, `routing`, `priority: high`, `phase-2`
**Assignee:** @Renaldi710

#### Description
Saatnya nyambungin semua layer dan register routes. Kita pakai **manual dependency injection** — nggak perlu framework DI yang ribet. Constructor injection udah cukup buat project skala ini.

#### Acceptance Criteria
- [ ] Routes di-register di `internal/route/route.go` dengan versioning `/api/v1`
- [ ] DI di-setup di `cmd/server/main.go`: Config → Repository → Service → Handler → Routes
- [ ] App bisa dijalankan via `make run` dan semua endpoint berfungsi
- [ ] Graceful shutdown implemented

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/route-registration
```

#### PR Guide
```bash
git add .
git commit -m "feat: route registration, DI setup, and graceful shutdown"
git push -u origin feature/route-registration

gh pr create \
  --base develop \
  --title "feat: Route Registration & Dependency Injection Wiring" \
  --body "## Summary
- Route registration dengan API versioning (v1)
- Manual DI wiring di main.go
- Graceful shutdown via OS signal

## How to Test
make run
# lalu hit http://localhost:3000/api/health
# dan http://localhost:3000/api/v1/players

## Checklist
- [x] Routes registered properly
- [x] DI chain working
- [x] Graceful shutdown
- [x] make run works"
```

---

## 🗄️ PHASE 3: Database Integration

> **Goal:** Mengganti in-memory storage dengan PostgreSQL. Implement migrations, connection pooling, dan repository pattern yang production-ready.

---

### 📌 Issue #11: PostgreSQL Connection & Connection Pooling

**Labels:** `feature`, `database`, `priority: critical`, `phase-3`
**Assignee:** @Renaldi710

#### Description
Waktunya main serius — kita connect ke PostgreSQL! Kita pakai `pgx` (pure Go PostgreSQL driver) yang performanya jauh lebih bagus dari `lib/pq`. Plus, kita setup connection pooling biar nggak bikin DB overload.

#### Acceptance Criteria
- [ ] Package `internal/database/postgres.go` untuk manage connection
- [ ] Connection pooling dengan `pgxpool`
- [ ] Config-driven connection string (dari Config struct)
- [ ] Health check untuk database connection
- [ ] Graceful close saat app shutdown

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/database-connection
```

#### Dependencies
```bash
go get github.com/jackc/pgx/v5
```

#### PR Guide
```bash
git add .
git commit -m "feat: PostgreSQL connection with pgxpool connection pooling"
git push -u origin feature/database-connection

gh pr create \
  --base develop \
  --title "feat: PostgreSQL Connection & Connection Pooling" \
  --body "## Summary
- PostgreSQL connection menggunakan pgx v5
- Connection pooling via pgxpool
- Health check endpoint update
- Graceful connection close

## Dependency Baru
- github.com/jackc/pgx/v5

## Checklist
- [x] Connection pooling working
- [x] Config-driven connection string
- [x] Health check includes DB status
- [x] Graceful shutdown closes DB pool"
```

---

### 📌 Issue #12: Database Migration System

**Labels:** `feature`, `database`, `migration`, `priority: high`, `phase-3`
**Assignee:** @Renaldi710

#### Description
Kita butuh migration system biar schema database kita version-controlled dan reproducible. Kita pakai `golang-migrate` — tool standar industri.

#### Acceptance Criteria
- [ ] Migration tool ter-setup (`golang-migrate`)
- [ ] Migration pertama: `create_players_table`
- [ ] Makefile commands: `migrate-up`, `migrate-down`, `migrate-create`
- [ ] Migration files tersimpan di folder `migrations/`

#### Migration SQL
```sql
-- migrations/000001_create_players_table.up.sql
CREATE TABLE IF NOT EXISTS players (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    position VARCHAR(2) NOT NULL CHECK (position IN ('GK', 'DF', 'MF', 'FW')),
    number INTEGER NOT NULL CHECK (number BETWEEN 1 AND 99),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE UNIQUE INDEX idx_players_number ON players(number);
CREATE INDEX idx_players_email ON players(email);

-- migrations/000001_create_players_table.down.sql
DROP TABLE IF EXISTS players;
```

#### Makefile Addition
```makefile
MIGRATE_URL=postgres://$(DB_USER):$(DB_PASSWORD)@$(DB_HOST):$(DB_PORT)/$(DB_NAME)?sslmode=$(DB_SSLMODE)

migrate-up:
	migrate -path migrations -database "$(MIGRATE_URL)" up

migrate-down:
	migrate -path migrations -database "$(MIGRATE_URL)" down

migrate-create:
	migrate create -ext sql -dir migrations -seq $(name)
```

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/database-migration
```

#### PR Guide
```bash
git add .
git commit -m "feat: database migration system with initial players table"
git push -u origin feature/database-migration

gh pr create \
  --base develop \
  --title "feat: Database Migration System" \
  --body "## Summary
- golang-migrate setup
- Migration: create_players_table
- Makefile commands untuk migration

## How to Run
make migrate-up   # apply migrations
make migrate-down # rollback

## Checklist
- [x] Migration files created
- [x] Makefile commands working
- [x] players table schema proper"
```

---

### 📌 Issue #13: PostgreSQL Player Repository Implementation

**Labels:** `feature`, `repository`, `database`, `priority: high`, `phase-3`
**Assignee:** @Renaldi710

#### Description
Sekarang kita bikin implementasi **nyata** dari `PlayerRepository` interface yang udah kita definisiin di Issue #7. Kali ini pakai PostgreSQL via `pgx`. Karena interface-nya sama, tinggal swap di DI — zero changes di service/handler layer. **Ini kekuatan Clean Architecture, bro!**

#### Acceptance Criteria
- [ ] `internal/repository/player_repository_postgres.go` implements `PlayerRepository`
- [ ] Semua query pakai **parameterized queries** (anti SQL injection)
- [ ] Pagination pakai `LIMIT` dan `OFFSET`
- [ ] Context propagation untuk timeout/cancellation
- [ ] DI di `main.go` di-switch dari in-memory ke PostgreSQL

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/player-repository-postgres
```

#### PR Guide
```bash
git add .
git commit -m "feat: PostgreSQL implementation of PlayerRepository"
git push -u origin feature/player-repository-postgres

gh pr create \
  --base develop \
  --title "feat: PostgreSQL Player Repository Implementation" \
  --body "## Summary
- Real PostgreSQL implementation of PlayerRepository interface
- Parameterized queries (SQL injection safe)
- Pagination with LIMIT/OFFSET
- Context propagation
- DI swap in main.go

## Breaking Changes
- In-memory implementation no longer used (kept for testing)

## Checklist
- [x] All CRUD operations work with PostgreSQL
- [x] Parameterized queries
- [x] Pagination working
- [x] DI updated in main.go"
```

---

## 🔒 PHASE 4: Security & Middleware

> **Goal:** Mengamankan API dengan authentication, authorization, rate limiting, dan security headers.

---

### 📌 Issue #14: JWT Authentication System

**Labels:** `feature`, `security`, `priority: critical`, `phase-4`
**Assignee:** @Renaldi710

#### Description
Authentication pakai **JWT (JSON Web Token)** — industri standard untuk REST API. Kita implement register, login, dan middleware auth yang protect endpoint-endpoint tertentu.

#### Endpoints
| Method | Endpoint | Description | Auth |
|--------|----------|-------------|------|
| `POST` | `/api/v1/auth/register` | Register user baru | ❌ |
| `POST` | `/api/v1/auth/login` | Login & dapat token | ❌ |
| `GET` | `/api/v1/auth/me` | Get current user info | ✅ |

#### Acceptance Criteria
- [ ] User model & migration (email, password_hash)
- [ ] Password hashing pakai `bcrypt`
- [ ] JWT token generation & validation
- [ ] Auth middleware yang protect routes
- [ ] Token expiry configurable via env
- [ ] Proper error messages (401 Unauthorized, 403 Forbidden)

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/jwt-authentication
```

#### PR Guide
```bash
git add .
git commit -m "feat: JWT authentication system with register, login, and middleware"
git push -u origin feature/jwt-authentication

gh pr create \
  --base develop \
  --title "feat: JWT Authentication System" \
  --body "## Summary
- User registration & login
- JWT token generation/validation
- Auth middleware for protected routes
- Password hashing with bcrypt

## Security Notes
- Passwords hashed with bcrypt (cost 10)
- JWT secret from env variable
- Token expiry configurable

## Endpoints
- POST /api/v1/auth/register
- POST /api/v1/auth/login
- GET /api/v1/auth/me (protected)

## Checklist
- [x] Register working
- [x] Login returns JWT
- [x] Auth middleware validates token
- [x] Protected routes return 401 without token"
```

---

### 📌 Issue #15: Security Middleware Stack

**Labels:** `feature`, `security`, `middleware`, `priority: high`, `phase-4`
**Assignee:** @Renaldi710

#### Description
Kita stack beberapa middleware keamanan penting. Ini bukan opsional — ini **wajib** sebelum production.

#### Middleware Stack
| Middleware | Purpose |
|-----------|---------|
| CORS | Cross-Origin Resource Sharing |
| Rate Limiter | Prevent abuse (100 req/min per IP) |
| Helmet | Security headers (XSS, clickjacking, etc.) |
| Request ID | Unique ID per request untuk tracing |
| Logger | Request/response logging |
| Recover | Panic recovery (anti crash) |

#### Acceptance Criteria
- [ ] CORS configured (configurable allowed origins)
- [ ] Rate limiter: 100 requests/minute per IP
- [ ] Security headers via Helmet middleware
- [ ] Request ID generated dan di-log
- [ ] Request logger dengan duration, status code, method, path
- [ ] Recover middleware mencegah panic crash server

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/security-middleware
```

#### PR Guide
```bash
git add .
git commit -m "feat: implement security middleware stack (CORS, rate limit, helmet)"
git push -u origin feature/security-middleware

gh pr create \
  --base develop \
  --title "feat: Security Middleware Stack" \
  --body "## Summary
- CORS, Rate Limiter, Helmet, Request ID, Logger, Recover
- All middlewares configurable via env

## Security Headers Added
- X-XSS-Protection
- X-Content-Type-Options
- X-Frame-Options
- Content-Security-Policy

## Checklist
- [x] CORS working
- [x] Rate limiter (100/min/IP)
- [x] Security headers
- [x] Request ID & logging
- [x] Panic recovery"
```

---

### 📌 Issue #16: Request Validation Middleware

**Labels:** `feature`, `middleware`, `priority: medium`, `phase-4`
**Assignee:** @Renaldi710

#### Description
Kita butuh validation layer yang reusable. Bikin custom validator middleware yang wrap `go-playground/validator` dan return error dalam format standard kita.

#### Acceptance Criteria
- [ ] Custom validator struct yang wrap `go-playground/validator`
- [ ] Helper function `ValidateStruct()` yang return `[]ErrorDetail`
- [ ] Custom validation error messages dalam bahasa yang user-friendly
- [ ] Terintegrasi dengan global error handler

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/request-validation
```

#### PR Guide
```bash
git add .
git commit -m "feat: reusable request validation with custom error messages"
git push -u origin feature/request-validation

gh pr create \
  --base develop \
  --title "feat: Request Validation Middleware" \
  --body "## Summary
- Custom validator wrapper
- User-friendly error messages
- Integrated with standard error format

## Checklist
- [x] Validator wrapper working
- [x] Custom error messages
- [x] Integration with error handler"
```

---

## 🧪 PHASE 5: Testing & Documentation

> **Goal:** Pastiin kode kita bisa dipercaya dengan automated tests dan dokumentasi API yang lengkap.

---

### 📌 Issue #17: Unit Tests — Repository & Service Layer

**Labels:** `testing`, `priority: high`, `phase-5`
**Assignee:** @Renaldi710

#### Description
Kode tanpa test itu utang teknis, bro. Kita mulai dari unit test untuk repository (pakai in-memory) dan service layer. Target coverage: **minimum 80%**.

#### Acceptance Criteria
- [ ] Unit tests untuk `PlayerRepository` (in-memory implementation)
- [ ] Unit tests untuk `PlayerService` (mock repository)
- [ ] Test cases cover: happy path, edge cases, error scenarios
- [ ] `make test` menjalankan semua tests dengan coverage report
- [ ] Coverage ≥ 80%

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/unit-tests
```

#### PR Guide
```bash
git add .
git commit -m "test: unit tests for repository and service layers"
git push -u origin feature/unit-tests

gh pr create \
  --base develop \
  --title "test: Unit Tests for Repository & Service Layers" \
  --body "## Summary
- Unit tests for PlayerRepository (in-memory)
- Unit tests for PlayerService (mocked repo)
- Coverage target: ≥ 80%

## How to Run
make test

## Checklist
- [x] Repository tests (happy + error paths)
- [x] Service tests (happy + error paths)
- [x] Coverage ≥ 80%"
```

---

### 📌 Issue #18: Integration Tests — API Endpoints

**Labels:** `testing`, `priority: high`, `phase-5`
**Assignee:** @Renaldi710

#### Description
Unit test aja nggak cukup. Kita perlu **integration test** yang test dari HTTP request sampai response. Fiber v3 punya built-in `app.Test()` yang powerful banget buat ini.

#### Acceptance Criteria
- [ ] Integration tests untuk semua Player CRUD endpoints
- [ ] Integration tests untuk Auth endpoints (register, login)
- [ ] Test menggunakan `app.Test()` dari Fiber
- [ ] Setup/teardown test database (atau in-memory untuk speed)
- [ ] Semua tests bisa jalan via `make test`

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/integration-tests
```

#### PR Guide
```bash
git add .
git commit -m "test: integration tests for all API endpoints"
git push -u origin feature/integration-tests

gh pr create \
  --base develop \
  --title "test: Integration Tests for API Endpoints" \
  --body "## Summary
- Full CRUD integration tests for Player
- Auth flow integration tests
- Uses Fiber app.Test()

## Checklist
- [x] Player CRUD tests
- [x] Auth flow tests
- [x] All tests pass"
```

---

### 📌 Issue #19: API Documentation with Swagger/OpenAPI

**Labels:** `documentation`, `priority: medium`, `phase-5`
**Assignee:** @Renaldi710

#### Description
Dokumentasi API itu bukan nice-to-have — ini **wajib**. Frontend engineer dan mobile engineer butuh ini buat develop. Kita pakai **Swagger/OpenAPI** via `swaggo/swag`.

#### Acceptance Criteria
- [ ] Swagger annotations di semua handlers
- [ ] Auto-generated `docs/swagger.json` dan `docs/swagger.yaml`
- [ ] Swagger UI accessible di `/swagger/*`
- [ ] Makefile command: `make swagger`
- [ ] Semua endpoints terdokumentasi lengkap (params, body, response)

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/api-documentation
```

#### PR Guide
```bash
git add .
git commit -m "docs: Swagger/OpenAPI documentation for all endpoints"
git push -u origin feature/api-documentation

gh pr create \
  --base develop \
  --title "docs: Swagger API Documentation" \
  --body "## Summary
- Swagger annotations on all handlers
- Auto-generated OpenAPI spec
- Swagger UI at /swagger/*

## Access
http://localhost:3000/swagger/index.html

## Checklist
- [x] All endpoints documented
- [x] Swagger UI accessible
- [x] make swagger generates docs"
```

---

## 🚢 PHASE 6: CI/CD & Deployment

> **Goal:** Automasi testing, build, dan deployment supaya kita bisa rilis dengan percaya diri.

---

### 📌 Issue #20: Dockerize Application

**Labels:** `devops`, `priority: critical`, `phase-6`
**Assignee:** @Renaldi710

#### Description
Containerize app kita pakai Docker. Multi-stage build supaya image-nya kecil dan secure.

#### Acceptance Criteria
- [ ] `Dockerfile` dengan multi-stage build (builder + runner)
- [ ] `docker-compose.yml` untuk local development (app + PostgreSQL)
- [ ] `.dockerignore` file
- [ ] Final image size < 30MB
- [ ] `make docker-build` dan `make docker-up` commands

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/dockerize
```

#### Implementation Hint
```dockerfile
# Dockerfile
# Stage 1: Build
FROM golang:1.26-alpine AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o main cmd/server/main.go

# Stage 2: Run
FROM alpine:3.22
RUN apk --no-cache add ca-certificates tzdata
WORKDIR /root/
COPY --from=builder /app/main .
COPY --from=builder /app/migrations ./migrations
EXPOSE 3000
CMD ["./main"]
```

```yaml
# docker-compose.yml
services:
  app:
    build: .
    ports:
      - "3000:3000"
    env_file:
      - .env
    depends_on:
      db:
        condition: service_healthy

  db:
    image: postgres:17-alpine
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: secret
      POSTGRES_DB: api_db
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres"]
      interval: 5s
      timeout: 5s
      retries: 5

volumes:
  postgres_data:
```

#### PR Guide
```bash
git add .
git commit -m "feat: dockerize application with multi-stage build"
git push -u origin feature/dockerize

gh pr create \
  --base develop \
  --title "feat: Dockerize Application" \
  --body "## Summary
- Multi-stage Dockerfile (< 30MB final image)
- docker-compose for local dev (app + PostgreSQL)
- .dockerignore

## How to Run
make docker-up

## Checklist
- [x] Multi-stage build
- [x] docker-compose working
- [x] Image size < 30MB"
```

---

### 📌 Issue #21: GitHub Actions CI/CD Pipeline

**Labels:** `devops`, `ci-cd`, `priority: critical`, `phase-6`
**Assignee:** @Renaldi710

#### Description
Setup CI/CD pipeline pakai GitHub Actions. Setiap push ke `develop` atau PR ke `main` harus trigger automated testing. Merge ke `main` trigger build dan (optionally) deploy.

#### Acceptance Criteria
- [ ] `.github/workflows/ci.yml` — triggered on PR to develop/main
- [ ] `.github/workflows/cd.yml` — triggered on push to main
- [ ] CI: lint, test, build
- [ ] CD: Docker build & push to registry
- [ ] Status badges di README

#### Implementation Hint
```yaml
# .github/workflows/ci.yml
name: CI

on:
  pull_request:
    branches: [develop, main]

jobs:
  test:
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:17
        env:
          POSTGRES_USER: postgres
          POSTGRES_PASSWORD: secret
          POSTGRES_DB: api_db_test
        ports:
          - 5432:5432
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5

    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-go@v5
        with:
          go-version: '1.26'
      - run: go mod download
      - run: go vet ./...
      - run: go test ./... -v -race -coverprofile=coverage.out
      - run: go build -o /dev/null cmd/server/main.go
```

#### Git Commands
```bash
git checkout develop
git pull origin develop
git checkout -b feature/ci-cd-pipeline
```

#### PR Guide
```bash
git add .
git commit -m "ci: setup GitHub Actions CI/CD pipeline"
git push -u origin feature/ci-cd-pipeline

gh pr create \
  --base develop \
  --title "ci: GitHub Actions CI/CD Pipeline" \
  --body "## Summary
- CI pipeline: lint, test, build (on PR)
- CD pipeline: Docker build & push (on merge to main)
- PostgreSQL service container for tests

## Checklist
- [x] CI triggers on PR
- [x] CD triggers on merge to main
- [x] Tests run with PostgreSQL
- [x] Build verification"
```

---

### 📌 Issue #22: Production Release v1.0.0

**Labels:** `release`, `priority: critical`, `phase-6`
**Assignee:** @Renaldi710

#### Description
Ini dia momen yang ditunggu-tunggu. Saatnya merge `develop` ke `main` dan tag release pertama kita. 🎉

#### Acceptance Criteria
- [ ] Semua issue dari Phase 1-6 sudah merged ke `develop`
- [ ] Semua tests pass di `develop`
- [ ] PR dari `develop` ke `main` sudah di-review
- [ ] Release tag `v1.0.0` sudah dibuat
- [ ] Release notes lengkap di GitHub Releases
- [ ] README final sudah comprehensive

#### Git Commands
```bash
# Buat PR dari develop ke main
gh pr create \
  --base main \
  --head develop \
  --title "Release v1.0.0" \
  --body "## 🎉 Release v1.0.0

### Features
- Complete CRUD REST API for Player domain
- PostgreSQL with migrations
- JWT Authentication
- Security middleware stack
- Swagger documentation
- Docker support
- CI/CD pipeline

### Infrastructure
- Clean Architecture
- Structured logging
- Standard API response format
- Connection pooling
- Rate limiting & CORS"

# Setelah PR di-merge ke main
git checkout main
git pull origin main
git tag -a v1.0.0 -m "Release v1.0.0 - Production Ready"
git push origin v1.0.0

# Buat GitHub Release
gh release create v1.0.0 \
  --title "🚀 v1.0.0 — Production Ready" \
  --notes "First stable release of the API.

## What's Included
- Player CRUD API
- JWT Authentication
- PostgreSQL + Migrations
- Docker & CI/CD
- Swagger Documentation
- Security Middleware Stack"
```

---

## 📊 Summary & Timeline Estimation

| Phase | Issues | Est. Duration | Priority |
|-------|--------|--------------|----------|
| **Phase 1:** Setup & Foundation | #1 — #5 | 2-3 hari | 🔴 Critical |
| **Phase 2:** Architecture & CRUD | #6 — #10 | 3-4 hari | 🔴 Critical |
| **Phase 3:** Database Integration | #11 — #13 | 2-3 hari | 🔴 Critical |
| **Phase 4:** Security & Middleware | #14 — #16 | 3-4 hari | 🟡 High |
| **Phase 5:** Testing & Docs | #17 — #19 | 3-4 hari | 🟡 High |
| **Phase 6:** CI/CD & Deployment | #20 — #22 | 2-3 hari | 🟡 High |
| **Total** | **22 Issues** | **~15-21 hari** | |

> **Pro tip:** Jangan skip Phase 1 dan 2. Fondasi yang kuat itu investasi. Project yang loncat langsung ke fitur tanpa arsitektur yang bener, pasti bakal refactor besar-besaran di tengah jalan. Trust the process! 💪

> **IMPORTANT:** Setiap PR **wajib** di-review sebelum di-merge. Self-review minimum: baca ulang semua diff, pastikan nggak ada credential yang ke-commit, dan test manual endpoint-nya.
