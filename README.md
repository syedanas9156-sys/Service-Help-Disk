# Service Help Desk

Full-stack service-request management starter using **ASP.NET Core 8 Web API**, **EF Core**, **SQL Server**, **JWT**, and **React + Vite**.

## Features
- User registration/login with BCrypt password hashing
- JWT-protected ticket endpoints
- Create and view service requests
- Categories and priority levels
- Admin-only status updates and dashboard summary endpoint
- Responsive React interface

## Structure
- `backend/ServiceHelpDesk.Api` — ASP.NET Core API
- `frontend` — React/Vite client
- `database.sql` — SQL Server database creation

## Run locally
1. Install .NET 8 SDK, Node.js, and SQL Server.
2. Execute `database.sql` in SQL Server Management Studio.
3. Update the connection string in `backend/ServiceHelpDesk.Api/appsettings.json`.
4. Run the API: `cd backend/ServiceHelpDesk.Api && dotnet restore && dotnet run --urls http://localhost:5000`.
5. In another terminal run the UI: `cd frontend && npm install && npm run dev`.
6. Open the Vite local URL (normally `http://localhost:5173`).

## Admin setup
Register an account, then promote it in SQL Server: `UPDATE Users SET Role='Admin' WHERE Email='admin@example.com';`. Sign out and back in to refresh the JWT role claim.

## API
- `POST /api/auth/register`
- `POST /api/auth/login`
- `GET /api/tickets` — authenticated; admins see all, users see their own
- `POST /api/tickets` — authenticated
- `PATCH /api/tickets/{id}/status` — Admin
- `GET /api/admin/summary` — Admin

## Before production
Replace the development JWT key with a strong secret stored outside source control, use HTTPS, restrict CORS to the deployed UI origin, and add rate limiting, audit logging, comprehensive validation, and automated tests. This repository is a starter implementation, not a production security review.
