# IT Helpdesk Frontend

React + Vite frontend for your IT Helpdesk backend. Role-aware dashboard, tickets, SLA tracking, escalations, assets, problems, services and technicians.

## Step 1: Prerequisites
- Node.js 18 or newer (`node -v`)
- Your backend running with MySQL and MongoDB connected

## Step 2: Add one route to the backend
The ticket form needs priority, category and status IDs, and your backend has no endpoint that lists them. Add one:

1. Copy `backend-additions/lookup.routes.js` to `IT-helpdesk_backend/routes/lookup.routes.js`.
2. In `server.js`, add next to the other routes:
   ```js
   const lookupRouter = require("./routes/lookup.routes");
   app.use("/api/lookups", lookupRouter);
   ```
3. Restart the backend (`npm run server`) and open `http://localhost:5000/api/lookups`. You should see JSON with `priorities`, `categories`, `statuses` and `departments`.

If a table or column name differs in your MySQL schema, adjust the four queries in that file.

## Step 3: Install the frontend
```bash
cd helpdesk-frontend
npm install
```

## Step 4: Point it at your API
`.env` already contains:
```
VITE_API_URL=http://localhost:5000/api
```
Change it if your backend uses another port or host. Restart `npm run dev` after editing `.env`.

## Step 5: Run it
```bash
npm run dev
```
Open http://localhost:5173. CORS is already enabled in your `server.js`, so no proxy is needed.

## Step 6: Sign in and try each role
`/api/auth/register` always creates a **role 1 (Employee)**. To test other roles, promote users in MySQL:
```sql
UPDATE USER SET role_id = 5 WHERE email = 'you@company.com';
```
| role_id | Role | Sees |
|---|---|---|
| 1 | Employee | Own tickets, create tickets, rate resolved tickets |
| 2 | Helpdesk agent | All tickets, assign, resolve, escalate |
| 3 | Technician | Tickets assigned to them, resolve |
| 4 | IT manager | Everything, plus the SLA breach list |
| 5 | Administrator | Everything |

Technicians must also have a row in the `TECHNICIAN` table for assignment to work.

## Step 7: Build for production
```bash
npm run build
```
The `dist/` folder is static. Host it anywhere, set `VITE_API_URL` to your public API before building, and add that site's origin to CORS in the backend.

## How the code is organised
```
src/
  api.js            fetch wrapper: adds the JWT, handles expired tokens
  auth.jsx          login state (token + user kept in localStorage)
  constants.js      role IDs and date helpers
  useLookups.js     loads dropdown options from /api/lookups
  components/       Layout (sidebar, role-filtered menu), ui (badges, modal, fields)
  pages/
    Dashboard.jsx   KPI strip, 14-day volume, status/priority mix, SLA breach ledger
    Tickets.jsx     searchable list, status filters, new-ticket form
    TicketDetail.jsx  history, activity feed, assign / resolve / escalate / feedback
    Resources.jsx   generic list page behind Assets, Problems, Services, Escalations, SLA, Technicians
  index.css         design tokens (colours, radius) and all styles
```

## How the dashboard works
Your backend has no statistics endpoint, so the dashboard calculates figures from the endpoints each role is allowed to call:
- `/incidents` for counts, status mix, priority mix and daily volume
- `/sla/overdue` (managers and admins) for the breach ledger
- `/technicians` (agents, managers, admins) for availability
- `/escalations` (staff) for pending escalations

For large ticket volumes, move these calculations into a `/api/dashboard` endpoint with SQL `GROUP BY` queries.

## Things to fix in the backend
These came up while reading your code:
1. **`config/` is missing from the zip.** `server.js` requires `./config/db` and `./config/mongo`. Keep them in your project.
2. **`PUT /api/incidents/:id` has no role check.** Any signed-in employee can send `status_id` and close their own ticket, or edit it. The UI hides those fields for employees, but the API should enforce it.
3. **Activity routes are open to every signed-in user.** Any employee can edit or delete any activity entry. Restrict `PUT` and `DELETE` to roles 4 and 5.
4. **`require("dotenv").config()` runs after other requires in `server.js`.** Move it to the first line so config files can read environment variables.
5. **`/api/sla` shows all records to every role**, including employees. Restrict it to roles 2 to 5 if that's not intended.
6. **Tokens expire after 1 hour.** The frontend signs the user out and returns to the login page when that happens.

## Extending
- Edit or delete assets, problems and services: add `PUT` and `DELETE` calls in `Resources.jsx` (the endpoints already exist).
- Add a new list page: copy any export at the bottom of `Resources.jsx`, change `endpoint`, `listKey` and `columns`, then add a route in `App.jsx` and a link in `Layout.jsx`.
- Change the look: edit the colour variables at the top of `index.css`.
