# Takt

API Java/Spring Boot de controle de tempo e produtividade: autenticação, perfil, categorias, níveis de produtividade, blocos de tempo e calendário.

Front-end: [takt-app](https://github.com/frgiovanna/takt-app), de [@frgiovanna](https://github.com/frgiovanna).

## Stack
- Java 21
- Spring Boot
- Spring Security
- JPA/Hibernate
- PostgreSQL
- Swagger/OpenAPI

## Como rodar

Você só precisa do Docker.

```bash
git clone https://github.com/FagnerRumenigg/Takt.git
cd Takt
docker compose up --build -d
```

Depois, abra `http://localhost:8080/takt/swagger-ui.html`.

O Compose compila a aplicação e sobe a API com um PostgreSQL próprio. As migrations criam o schema e as categorias globais.

Se as portas 8080 ou 5432 estiverem ocupadas, defina `API_HOST_PORT` ou `DB_HOST_PORT` antes de subir.

### Primeiro acesso
1. Crie a conta em `POST /takt/auth/register`.
2. O e-mail é simulado no log: rode `docker compose logs api`, copie o `token` do link de confirmação e envie em `POST /takt/auth/confirm-email?token=...`.
3. Faça login e use o access token no botão `Authorize` do Swagger.

### Parar ou recomeçar
```bash
docker compose down      # para e mantém os dados
docker compose down -v   # apaga o banco
```

## Variáveis
Fora do Compose, a aplicação exige `DB_PASSWORD` e `JWT_SECRET` (pelo menos 32 caracteres), no ambiente ou em um arquivo `.env` na raiz. Opcionais: `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USERNAME` e `SERVER_PORT`.

## Endpoints principais
- `POST /takt/auth/register`
- `POST /takt/auth/login`
- `GET /takt/auth/info`
- `PUT /takt/auth/user`
- `POST /takt/auth/confirm-email`
- `POST /takt/auth/resend-confirmation`
- `POST /takt/auth/forgot-password`
- `POST /takt/auth/reset-password`
- `POST /takt/auth/refresh`
- `POST /takt/auth/logout`
- `GET /takt/categories`
- `POST /takt/categories`
- `PATCH /takt/categories/{id}`
- `DELETE /takt/categories/{id}`
- `GET /takt/productivity-levels`
- `PATCH /takt/productivity-levels`
- `GET /takt/time-entries`
- `GET /takt/time-entries/day`
- `POST /takt/time-entries`
- `PATCH /takt/time-entries/{id}`
- `DELETE /takt/time-entries/{id}`
- `GET /takt/calendar?startDate=2026-07-01&endDate=2026-07-31`

## Observações
- `birthDate` usa formato `dd/MM/yyyy`
- os links de e-mail são simulados em log por enquanto
- o acesso autenticado usa `Bearer <accessToken>`
- as credenciais do `docker-compose.yml` são apenas para desenvolvimento local
- `POST /takt/auth/register` cria automaticamente os 4 níveis padrão de produtividade do usuário
- blocos de tempo validam título obrigatório, nota opcional, limite de 500 caracteres, ordem temporal e conflito de horários
- `GET /takt/calendar` reúne blocos do dia, categorias e níveis de produtividade para o dashboard diário
- o seed inicial cria categorias globais padrão: Reunião, Programação, Estudo, Pausa, Almoço e Exercício

## Build de release
Para gerar e publicar no Docker Hub a imagem `linux/amd64` e `linux/arm64`:
```bash
mvn clean install -Pbuild-image
```
