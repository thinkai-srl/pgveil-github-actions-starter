# Reproducible pgveil Policy & Masking Benchmark

Transparent, reproducible measurements recorded on a single developer workstation (Windows, Node.js v26.13.0, zero external network calls, zero AI sub-processors).

## Measured Results

| Workload | Scale | Measured Time | Throughput / Output |
| :--- | :--- | :---: | :--- |
| **PostgreSQL DDL PII Scan (`StrictPIIGuard` classification)** | 50 tables · 350 columns (`email`, `full_name`, `phone`, `iban`, `cnp`) | **9.0 ms** | ~38,800 columns/sec |
| **Declarative `masking.yaml` Generation** | 50 tables · 350 columns | **3.0 ms** | 958 lines valid YAML |
| **Deterministic Flat-File Masking (`hmac_email`, `synthetic_phone`, `preserve_format_iban`)** | 25,000 rows · 100,000 cells (2.11 MB) | **1.39 s** | **~17,992 rows/sec** |

## Methodology & Scope

- **Environment:** Local single-thread execution in Node.js (`v26.13.0`) using pgveil's pure TypeScript policy/masking engine (the production Go CLI executes streaming PostgreSQL/SQL Server `COPY` pipelines with multi-worker parallelism inside your VPC).
- **Zero data egress:** All parsing, PII detection, YAML synthesis, and deterministic HMAC masking execute 100% locally with zero outbound HTTP calls.
- **Referential integrity:** Deterministic HMAC strategies (`hmac_uuid`, `hmac_email`) map identical primary/foreign keys consistently across tables and runs without storing lookup tables.

## Try It Yourself

- **Online Validator & PII Scanner (100% client-side in browser):** https://pgveil.com/en/tools/yaml-policy-validator
- **CI/CD Starter Workflow:** [`.github/workflows/pgveil-pii-gate.yml`](./.github/workflows/pgveil-pii-gate.yml)
- **Start 14-Day Free Pilot:** https://pgveil.com/en/onboarding
