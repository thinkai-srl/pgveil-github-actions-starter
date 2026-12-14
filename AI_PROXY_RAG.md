# Safe Database Access for AI Agents, RAG & LLMs (`pgveil ai-proxy`)

Use `pgveil ai-proxy` inside your VPC to sit between your PostgreSQL / SQL Server database and any AI agent, RAG pipeline, or SQL copilot (Cursor, Claude, ChatGPT, LangChain).

## What It Prevents
- **Zero raw PII sent to LLMs:** emails, IBANs, EU National IDs (DE Steuer-ID, NL BSN, PL PESEL, FR NIR, ES DNI, IT Codice Fiscale, UK NINO, RO CNP), phone numbers, and free-text notes are deterministically masked on the wire before any query result reaches the model.
- **Read-Only Enforcement:** blocks `INSERT`, `UPDATE`, `DELETE`, `DROP`, and `TRUNCATE` queries from AI agents.
- **Audit Trail:** logs query metadata and SHA-256 policy digests without storing raw customer rows.

## Quick Start

```bash
export SOURCE_DATABASE_URL="postgres://readonly@prod-replica.internal:5432/app"
export PGVEIL_HMAC_SECRET="your-32-char-secret"

# Start local/VPC read-only PII-masking proxy on port 15432
pgveil ai-proxy \
  --policy ./masking.yaml \
  --listen 127.0.0.1:15432 \
  --source "$SOURCE_DATABASE_URL"
```

Point your RAG ingestion worker or AI SQL assistant to `postgres://127.0.0.1:15432/app` — every result set arrives structurally valid, FK-consistent, and 100% free of real customer PII.
