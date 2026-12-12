# pgveil GitHub Actions Starter (PostgreSQL + StrictPIIGuard)

Minimal, copy-paste starter repository showing how to enforce **declarative PostgreSQL data masking**, **FK-preserving subsetting**, and **fail-closed PII drift detection (`StrictPIIGuard`, exit code `10`)** inside GitHub Actions Pull Requests.

## What's Included

- [`schema.sql`](./schema.sql) — Sample PostgreSQL schema (`public.customers`, `public.orders`, `public.invoices`) with realistic PII fields (`email`, `phone`, `iban`, `cnp`).
- [`masking.yaml`](./masking.yaml) — Declarative `pgveil` policy with `strict_pii_guard: true`, deterministic `hmac_email`, `hmac_uuid`, `preserve_format_iban`, and relational subsetting.
- [`.github/workflows/pgveil-pii-gate.yml`](./.github/workflows/pgveil-pii-gate.yml) — GitHub Actions CI gate that validates `masking.yaml` against the live PostgreSQL schema and **fails the PR with exit code `10`** if a migration adds an unmapped PII column.
- [`.github/pull_request_template.md`](./.github/pull_request_template.md) — Ready-to-use PR checklist for database migrations and staging safety.

## Try Triggering Exit Code `10` (`StrictPIIGuard`)

1. Create a new branch and add a PII column to `schema.sql`:
   ```sql
   ALTER TABLE public.customers ADD COLUMN secondary_email TEXT;
   ```
2. Open a Pull Request without adding `secondary_email` to `masking.yaml`.
3. The **pgveil PII Gate** workflow detects the unmapped PII column and fails closed with **exit code `10`**, blocking unmasked data from ever reaching staging.

## Useful Links

- **pgveil Documentation & Quickstart:** https://pgveil.com/en/docs/quickstart
- **Online `masking.yaml` Linter & Validator:** https://pgveil.com/en/tools/yaml-policy-validator
- **Free Schema & PII Tools:** https://pgveil.com/en/tools
- **Start 14-Day Free Pilot:** https://pgveil.com/en/onboarding
