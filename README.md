# J.J SecureVault

Aplicación full-stack de notas privadas: frontend React/Vite, API Express, PostgreSQL, sesiones persistentes y cifrado autenticado AES-256-GCM.

## Despliegue en Railway

La raíz incluye un Dockerfile de producción que reconstruye el código desde los segmentos de `.deploy/`, compila React y ejecuta Express. El mismo servicio atiende la interfaz web y la API.

### Variables privadas requeridas en Railway

- `DATABASE_URL=${{Postgres.DATABASE_URL}}`
- `NODE_ENV=production`
- `TRUST_PROXY=1`
- `DB_SSL=true`
- `SESSION_SECRET`: secreto aleatorio largo y único.
- `ENCRYPTION_KEY_BASE64`: 32 bytes aleatorios codificados en Base64.
- `KEY_VERSION=1`
- `APP_URL` y `FRONTEND_ORIGIN`: dominio HTTPS de este servicio.

Las variables sensibles se configuran en Railway, nunca en GitHub. La clave de cifrado debe guardarse en un gestor seguro y mantenerse sin cambios; perderla hace irrecuperables los datos cifrados. La recuperación por correo requiere configurar también `BREVO_API_KEY` y `MAIL_FROM`.

### Salud

El endpoint `/health` debe responder:

```json
{"ok":true,"data":{"status":"ok"}}
```

Este repositorio es público según autorización del propietario. No se han incluido credenciales de producción ni claves privadas.
