# Auth API (.NET 9 – Minimal API)

A simple demo authentication backend, used by the Flutter package `animated_login`.
Built with **.NET 9 Minimal API**, it supports email/password login and includes a health-check endpoint.

---

## 📦 Project creation

```bash
# from scratch
dotnet new web -n AuthApi

# enter the project folder
cd AuthApi
```

---

## ⚙️ Main files

### `Program.cs`

Defines the middleware pipeline and endpoints:

* **CORS** (open in dev for multiple localhost origins)
* **Swagger** (enabled only in Development)
* **/auth/login** → POST with `{ email, password }`
* **/healthz** → GET for health check

### `Model.cs`

Defines the **DTOs**:

* `LoginRequest` → login input
* `LoginResponse` → login output with `username` and `token`
* `Utils` → helper methods (SHA256 hashing, email validation)

---

## ▶️ Build & Run

### Build

```bash
dotnet build
```

### Run

```bash
dotnet run --urls http://localhost:5271
```

> In development you can also use:

```bash
dotnet watch run --urls http://localhost:5271
```

to auto-reload on file changes.

The server exposes:

* `http://localhost:5271/healthz` → ✅ status check
* `http://localhost:5271/auth/login` → 🔑 login

---

## 🔍 Testing with REST Client

The repo includes a [`tests.http`](./tests.http) file with ready-to-use requests:

```http
### Health
GET http://localhost:5271/healthz

### Login OK
POST http://localhost:5271/auth/login
Content-Type: application/json

{
  "email": "paolo@example.com",
  "password": "password123"
}
```

With the **REST Client** VS Code extension:

1. Open `tests.http`
2. Click **Send Request** above each block
3. Inspect responses inline in the editor

---

## 📑 Endpoints

* **GET /healthz**

  * ✅ 200 OK: `{ "status": "ok" }`

* **POST /auth/login**

  * Body: `{ "email": "...", "password": "..." }`
  * ✅ 200 OK: `{ "username": "paolo", "token": "..." }`
  * ❌ 400 BadRequest: `{ "error": "invalid_email" | "password_too_short" }`
  * ❌ 401 Unauthorized: `{ "error": "invalid_credentials" }`

---

## 🚀 Next steps

* Improve error handling with `ProblemDetails`
* Replace in-memory dictionary with a real database
* Add refresh tokens and logout support

