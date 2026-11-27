# IT Helpdesk & Incident Management System

A database-driven IT support management application developed as a DBMS capstone project. It combines a normalized MySQL database, a Node.js REST API, a React frontend and MongoDB activity storage.

## Problem Statement

Manual IT complaint management through emails, calls and spreadsheets can cause delayed resolutions, poor tracking and a lack of accountability.

## Proposed Solution

A centralized system for reporting incidents, assigning technicians, tracking progress, monitoring SLA deadlines, managing escalations and maintaining secure role-based access.

## Features

- Employee incident reporting and tracking
- Technician assignment and incident status management
- Priority and category management
- SLA monitoring and escalation records
- Asset, service and problem management
- Resolution and employee feedback records
- Incident history and audit logs
- JWT authentication, bcrypt password hashing and role-based authorization
- MongoDB incident activity storage

## Technology Stack

| Component | Technology |
|---|---|
| Frontend | React, Vite, React Router |
| Backend | Node.js, Express.js |
| Relational database | MySQL, mysql2 |
| NoSQL database | MongoDB, Mongoose |
| Authentication | JWT, bcrypt |
| Testing | Thunder Client, MySQL Workbench, MongoDB Compass |
| Version control | Git and GitHub |

## User Roles

| Role | Intended responsibility |
|---|---|
| Employee | Report and track own incidents |
| Helpdesk Agent | Manage incidents and coordinate technician assignment |
| Technician | Investigate and resolve assigned incidents |
| IT Manager | Monitor SLA deadlines, escalations and support operations |
| Administrator | Manage the overall system |

Actual API permissions are enforced by the backend middleware and controllers.

## System Workflow

Employee reports an incident → Helpdesk agent reviews and assigns it → Technician investigates and resolves it → Incident is closed and feedback can be recorded. Managers monitor deadlines and escalations throughout the lifecycle.

Incident statuses: Open, Assigned, In Progress, Pending, Resolved, Closed and Escalated.

## Database Design

The primary database, `helpdesk_db`, contains 22 relational tables organized to reduce redundancy and maintain referential integrity.

| Module | Tables |
|---|---|
| Organization and users | DEPARTMENT, ROLE, USER, SUPPORT_TEAM, TECHNICIAN |
| Incident management | INCIDENT, INCIDENT_CATEGORY, PRIORITY, INCIDENT_STATUS, INCIDENT_HISTORY |
| SLA and escalation | SLA, SLA_TRACKING, ESCALATION |
| Resources and problems | ASSET, SERVICE, PROBLEM, INCIDENT_ASSET, INCIDENT_SERVICE, INCIDENT_PROBLEM |
| Resolution and auditing | RESOLUTION, FEEDBACK, AUDIT_LOG |

The INCIDENT table is the central entity. Junction tables represent many-to-many relationships between incidents and assets, services and problems.

## DBMS Concepts Implemented

- ER/EER modeling, relational schemas and normalization up to 3NF
- Primary keys, foreign keys, unique constraints and referential integrity
- Joins, subqueries, aggregation, GROUP BY, HAVING, CTEs and window functions
- Views: `Open_Incidents`, `SLA_Monitoring`
- Indexes: `idx_incident_status`, `idx_incident_priority`; query plan analysis using EXPLAIN
- Stored procedures: `GetIncidentDetails`, `GetIncidentsByPriority`
- Stored function: `GetResponseTime`
- Triggers: `trg_incident_status_update`, `trg_technician_assignment`
- Transactions: COMMIT, ROLLBACK and SAVEPOINT
- Two-session concurrency demonstration using SELECT FOR UPDATE
- Database-level roles and privileges for administrators, agents and viewers

## MongoDB Integration

MongoDB database: `helpdesk_nosql`  
Collection: `incident_activities`

MySQL stores core relational records while MongoDB stores flexible incident activity documents. MongoDB is not an automatic replica of MySQL; activity documents must be explicitly written by the application.

## REST API

| Method | Endpoint | Description |
|---|---|---|
| POST | `/api/auth/login` | Authenticate user |
| GET | `/api/incidents` | Retrieve accessible incidents |
| GET | `/api/incidents/:id` | Retrieve incident details |
| POST | `/api/incidents` | Create incident |
| PUT | `/api/incidents/:id` | Update incident |
| DELETE | `/api/incidents/:id` | Delete incident if authorized |

Additional API modules include technicians, SLA, feedback, assets, services, problems and escalations.

## Local Setup

### Prerequisites

Install Node.js, npm, MySQL and MongoDB. MySQL Workbench and MongoDB Compass are useful for inspecting data.

### 1. Clone the repository

```bash
git clone https://github.com/harshitasaini631-cyber/IT-helpdesk-backend.git
cd IT-helpdesk-backend
```

### 2. Configure MySQL

Create or import `helpdesk_db` using the SQL scripts in the `database/` directory. Import schema and sample data before dependent views, routines and triggers. Run transaction and permission demonstrations separately on a test database; do not rerun seed data against an existing populated database.

### 3. Configure environment variables

Create a local `.env` file. Use the exact variable names referenced in the backend configuration. Typical settings include MySQL host, port, username, password and database name, MongoDB connection URI, JWT secret and server port. Never commit actual credentials.

### 4. Start the backend

```bash
npm install
npm run server
```

Default local backend URL: `http://localhost:5000`.

### 5. Start the frontend

Navigate to the frontend directory containing its own `package.json`. In the current local folder layout:

```bash
cd helpdesk-frontend/helpdesk-frontend
npm install
npm run dev
```

Open the URL printed by Vite (typically `http://localhost:5173`). If the repository folder layout differs, adjust the path accordingly.

## Security and Testing

The following employee API scenarios were tested during development:

| Test | Observed result |
|---|---|
| Create incident | 201 Created |
| Retrieve own incidents | Successful |
| Access another employee's incident | 404 Not Found |
| Supply another user's ID during creation | Authenticated user ID retained |
| Update another employee's incident | 404 Not Found |
| Unauthorized incident deletion | 403 Forbidden |

Parameterized SQL queries help prevent SQL injection. Database-level privilege tests demonstrated that an agent could read incidents but was denied deletion, and a viewer could read incidents but was denied updates.

## Suggested Repository Organization

```text
IT-helpdesk-backend/
├── config/
├── controllers/
├── routes/
├── middleware/
├── models/
├── database/
├── helpdesk-frontend/
├── screenshots/
├── server.js
├── package.json
└── README.md
```

## Future Scope

- Scheduled automatic escalation of overdue incidents
- Email notifications and SLA breach alerts
- Improved ticket-number generation and input validation
- Technician workload analytics and automated assignment
- Cloud deployment and comprehensive end-to-end security testing

## Conclusion

This project demonstrates how relational database design, advanced SQL, transaction management, concurrency control, access control and NoSQL integration can be applied to a real-world IT support management system.

Developed as an academic DBMS capstone project.
