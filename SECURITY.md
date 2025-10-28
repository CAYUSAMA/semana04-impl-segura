# SECURITY checklist

- Enforce MFA for repo admins and contributors.
- Use GitHub Environments with protected secrets.
- Least-privilege permissions in workflows (contents:read, packages:write).
- SAST (Semgrep OWASP Top 10) and dependency audit on every push.
- Use Docker minimal base image, non-root user, and only production deps.
- Expose only /health publicly; enable TLS on reverse proxy in staging.
- Tag images by immutable SHA; keep N previous images for rollback.
- Log structured events; keep CI artifacts (audit reports) for traceability.
