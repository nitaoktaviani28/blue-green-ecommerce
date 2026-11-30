# NEXORA — Electronics Commerce

Starter project: React frontend monolith + Node.js/Express microservices + MySQL.

## Architecture
- `frontend`: React + Vite storefront and admin-ready UI 
- `backend/gateway`: API gateway (port 8080)
- `backend/services/auth`: registration/login with bcrypt + JWT (port 3001)
- `backend/services/products`: product catalog API (port 3002)
- `backend/services/orders`: order API (port 3003)
- `backend/services/cart`, `inventory`, `payments`, `notifications`: extensible service starters
- `database/init`: MySQL schema and seed catalog

## Run with Docker
1. Copy `.env.example` to `.env`.
2. Run `docker compose up --build`.
3. Open http://localhost:5173

Demo account (seeded by the UI is not automatic): register a new account from the UI.
API gateway: http://localhost:8080/health

## Run frontend/backend locally
- MySQL must be running and configured with `.env`.
- In each backend service folder run `npm install && npm run dev`.
- In `frontend`, run `npm install && npm run dev`.

## Important production work
This is a production-oriented starter, not a fully audited payment system. Before selling:
- use managed secrets and HTTPS; rotate JWT secrets
- add refresh-token rotation, rate limiting, request validation and audit logs
- integrate a real payment provider and verify webhooks server-side
- add migrations, automated tests, observability, backups and CI/CD
- use an outbox/event broker (RabbitMQ/Kafka) for reliable async events
- isolate each service database/user in production; the included local setup uses one MySQL server for convenience



## GitHub Actions: individual build & push workflows

Each service has its own workflow under `.github/workflows/`. A change to one service only triggers that service's pipeline (using `paths` filters).

| Workflow file | Docker Hub repository |
|---|---|
| `frontend.yml` | `nexora-frontend` |
| `api-gateway.yml` | `nexora-api-gateway` |
| `auth-service.yml` | `nexora-auth-service` |
| `product-service.yml` | `nexora-product-service` |
| `order-service.yml` | `nexora-order-service` |
| `cart-service.yml` | `nexora-cart-service` |
| `inventory-service.yml` | `nexora-inventory-service` |
| `payment-service.yml` | `nexora-payment-service` |
| `notification-service.yml` | `nexora-notification-service` |

### One-time setup

1. Create a Docker Hub account.
2. Create the nine repositories listed above and set each repository visibility to **Public**.
3. Create a Docker Hub access token with **Read & Write** permissions.
4. In GitHub, open **Settings → Secrets and variables → Actions**.
5. Add repository secrets:
   - `DOCKERHUB_USERNAME`: your Docker Hub username
   - `DOCKERHUB_TOKEN`: your Docker Hub access token (not your account password)
6. Optional: add repository variable `VITE_API_URL` for the API URL embedded into the frontend build. The default is `http://localhost:8080`.

### Trigger behavior

- Push to `main`: builds and pushes `latest` and `sha-<commit>` tags.
- Pull request targeting `main`: builds the image but does not push it.
- Push a version tag such as `v1.0.0`: builds and pushes the version tag and commit SHA.
- `workflow_dispatch`: each workflow can also be started manually from the GitHub Actions tab.
- Path filters keep service workflows independent. A change to a shared root file (for example `docker-compose.yml`) does not automatically rebuild every image.

### Publish and run images

Set your Docker Hub namespace in `.env`:

```env
DOCKERHUB_USERNAME=your-dockerhub-username
VITE_API_URL=http://localhost:8080
```

Then:

```bash
docker compose pull
docker compose up -d
```

For local source builds:

```bash
docker compose up --build
```

The frontend Dockerfile uses a multi-stage build: Vite compiles the React app and Nginx serves the production static files on container port 80 (mapped to host port 5173 in Compose).

**Important:** `VITE_API_URL` is embedded into the frontend at build time. For a public deployment, set it to a reachable public API URL or preferably a same-origin `/api` route handled by a reverse proxy, then run the frontend workflow again.

**Registry note:** GitHub Actions can push images to the Docker Hub repositories, but repository creation and setting visibility to Public are one-time manual Docker Hub steps. The workflows do not create Docker Hub repositories.
