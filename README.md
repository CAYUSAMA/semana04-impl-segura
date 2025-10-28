# Implementación Segura de Aplicaciones – Ejemplo (Semana 04)

Este repositorio de ejemplo acompaña el informe. Muestra cómo:
1) Ejecutar la app localmente y desplegar manualmente a un entorno de pruebas.
2) Automatizar con GitHub Actions (pruebas, SAST, auditoría, build y despliegue).
3) Verificar con una prueba de humo `GET /health`.

## Requisitos
- Node 20.x, Docker y docker-compose.
- Servidor de pruebas con Docker y acceso SSH.
- Registro de contenedores (GHCR).

## Uso local
```bash
npm ci
npm start
curl -f http://localhost:3000/health
```

## Despliegue manual (staging)
```bash
docker build -t secure-app:local .
docker run -d --name secure-app -p 80:3000 --env-file .env secure-app:local
curl -f http://<HOST>/health
```

## CI/CD (GitHub Actions)
- Configure **Secrets** en *Settings > Secrets and variables > Actions* o *Environments*:
  - `STAGING_HOST`, `STAGING_USER`, `STAGING_SSH_KEY` (clave privada), opcional `SEMGREP_APP_TOKEN`.
- Habilite GitHub Packages (GHCR).
- Haga push a `main` y revise el workflow **CI/CD**.

## Rollback
- Mantenga N tags previos (por SHA). Para volver:
  ```bash
  docker pull ghcr.io/<org>/<repo>/secure-app-sample:<SHA_PREVIO>
  docker rm -f secure-app || true
  docker run -d --name secure-app -p 80:3000 --env-file /opt/secure-app/.env ghcr.io/<org>/<repo>/secure-app-sample:<SHA_PREVIO>
  ```
