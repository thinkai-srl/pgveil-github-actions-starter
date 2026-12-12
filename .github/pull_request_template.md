## Database & PII Masking Checklist

- [ ] Every new table/column introduced in SQL migrations is mapped in `masking.yaml`.
- [ ] `strict_pii_guard: true` passes with zero unmapped PII columns (`exit code 0`, not `exit code 10`).
- [ ] Staging email domain is set to a non-routable domain (e.g., `staging.example.invalid`).
- [ ] Foreign-key join columns (`id`, `customer_id`, `order_id`) use the same deterministic strategy (`hmac_uuid`) to preserve referential integrity.
- [ ] Validated locally or via [pgveil YAML Policy Validator](https://pgveil.com/en/tools/yaml-policy-validator).
