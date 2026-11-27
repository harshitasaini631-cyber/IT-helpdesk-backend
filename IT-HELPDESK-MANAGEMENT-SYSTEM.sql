CREATE DATABASE helpdesk_db;

USE helpdesk_db;

CREATE TABLE DEPARTMENT (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE ROLE (
    role_id INT PRIMARY KEY AUTO_INCREMENT,
    role_name VARCHAR(50) UNIQUE NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE USER (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    department_id INT,
    role_id INT,
    password_hash VARCHAR(255) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (department_id)
    REFERENCES DEPARTMENT(department_id),

    FOREIGN KEY (role_id)
    REFERENCES ROLE(role_id)
);
CREATE TABLE SUPPORT_TEAM (
    team_id INT PRIMARY KEY AUTO_INCREMENT,
    team_name VARCHAR(100) UNIQUE NOT NULL,
    description VARCHAR(255),
    manager_id INT,

    FOREIGN KEY (manager_id)
    REFERENCES USER(user_id)
);

CREATE TABLE TECHNICIAN (
    technician_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT UNIQUE NOT NULL,
    team_id INT,
    specialization VARCHAR(100),
    availability_status VARCHAR(30),

    FOREIGN KEY (user_id)
    REFERENCES USER(user_id),

    FOREIGN KEY (team_id)
    REFERENCES SUPPORT_TEAM(team_id)
);

USE helpdesk_db;

CREATE TABLE INCIDENT_CATEGORY (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE PRIORITY (
    priority_id INT PRIMARY KEY AUTO_INCREMENT,
    priority_name VARCHAR(30) UNIQUE NOT NULL,
    response_time_hours INT NOT NULL,
    resolution_time_hours INT NOT NULL
);

CREATE TABLE INCIDENT_STATUS (
    status_id INT PRIMARY KEY AUTO_INCREMENT,
    status_name VARCHAR(50) UNIQUE NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE INCIDENT (
    incident_id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_number VARCHAR(30) UNIQUE NOT NULL,
    user_id INT NOT NULL,
    category_id INT NOT NULL,
    priority_id INT NOT NULL,
    status_id INT NOT NULL,
    subject VARCHAR(150) NOT NULL,
    description TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES USER(user_id),
    FOREIGN KEY (category_id)
        REFERENCES INCIDENT_CATEGORY(category_id),
    FOREIGN KEY (priority_id)
        REFERENCES PRIORITY(priority_id),
    FOREIGN KEY (status_id)
        REFERENCES INCIDENT_STATUS(status_id)
);

CREATE TABLE INCIDENT_HISTORY (
    history_id INT PRIMARY KEY AUTO_INCREMENT,
    incident_id INT NOT NULL,
    changed_by INT NOT NULL,
    old_status_id INT,
    new_status_id INT NOT NULL,
    remarks TEXT,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (incident_id)
        REFERENCES INCIDENT(incident_id),
    FOREIGN KEY (changed_by)
        REFERENCES USER(user_id),
    FOREIGN KEY (old_status_id)
        REFERENCES INCIDENT_STATUS(status_id),
    FOREIGN KEY (new_status_id)
        REFERENCES INCIDENT_STATUS(status_id)
);

USE helpdesk_db;

-- 1. SLA
CREATE TABLE SLA (
    sla_id INT PRIMARY KEY AUTO_INCREMENT,
    sla_name VARCHAR(100) NOT NULL,
    priority_id INT NOT NULL,
    response_time_hours INT NOT NULL,
    resolution_time_hours INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,

    FOREIGN KEY (priority_id)
    REFERENCES PRIORITY(priority_id)
);

-- 2. SLA_TRACKING
CREATE TABLE SLA_TRACKING (
    tracking_id INT PRIMARY KEY AUTO_INCREMENT,
    incident_id INT UNIQUE NOT NULL,
    sla_id INT NOT NULL,
    response_due_at DATETIME NOT NULL,
    resolution_due_at DATETIME NOT NULL,
    first_response_at DATETIME,
    resolved_at DATETIME,
    response_breached BOOLEAN DEFAULT FALSE,
    resolution_breached BOOLEAN DEFAULT FALSE,

    FOREIGN KEY (incident_id)
    REFERENCES INCIDENT(incident_id),

    FOREIGN KEY (sla_id)
    REFERENCES SLA(sla_id)
);

-- 3. ESCALATION
CREATE TABLE ESCALATION (
    escalation_id INT PRIMARY KEY AUTO_INCREMENT,
    incident_id INT NOT NULL,
    escalated_by INT NOT NULL,
    escalation_level INT NOT NULL,
    reason TEXT,
    escalated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (incident_id)
    REFERENCES INCIDENT(incident_id),

    FOREIGN KEY (escalated_by)
    REFERENCES USER(user_id)
);

-- 4. ASSET
CREATE TABLE ASSET (
    asset_id INT PRIMARY KEY AUTO_INCREMENT,
    asset_tag VARCHAR(50) UNIQUE NOT NULL,
    asset_name VARCHAR(100) NOT NULL,
    asset_type VARCHAR(50),
    serial_number VARCHAR(100) UNIQUE,
    assigned_user_id INT,
    department_id INT,
    purchase_date DATE,
    asset_status VARCHAR(30),

    FOREIGN KEY (assigned_user_id)
    REFERENCES USER(user_id),

    FOREIGN KEY (department_id)
    REFERENCES DEPARTMENT(department_id)
);

-- 5. SERVICE
CREATE TABLE SERVICE (
    service_id INT PRIMARY KEY AUTO_INCREMENT,
    service_name VARCHAR(100) UNIQUE NOT NULL,
    description VARCHAR(255),
    team_id INT,
    service_status VARCHAR(30),

    FOREIGN KEY (team_id)
    REFERENCES SUPPORT_TEAM(team_id)
);

USE helpdesk_db;

CREATE TABLE INCIDENT_ASSET (
    incident_id INT,
    asset_id INT,

    PRIMARY KEY (incident_id, asset_id),

    FOREIGN KEY (incident_id)
    REFERENCES INCIDENT(incident_id),

    FOREIGN KEY (asset_id)
    REFERENCES ASSET(asset_id)
);

CREATE TABLE INCIDENT_SERVICE (
    incident_id INT,
    service_id INT,

    PRIMARY KEY (incident_id, service_id),

    FOREIGN KEY (incident_id)
    REFERENCES INCIDENT(incident_id),

    FOREIGN KEY (service_id)
    REFERENCES SERVICE(service_id)
);

CREATE TABLE PROBLEM (
    problem_id INT PRIMARY KEY AUTO_INCREMENT,
    problem_title VARCHAR(150) NOT NULL,
    description TEXT,
    root_cause TEXT,
    problem_status VARCHAR(30),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE INCIDENT_PROBLEM (
    incident_id INT,
    problem_id INT,

    PRIMARY KEY (incident_id, problem_id),

    FOREIGN KEY (incident_id)
    REFERENCES INCIDENT(incident_id),

    FOREIGN KEY (problem_id)
    REFERENCES PROBLEM(problem_id)
);

CREATE TABLE RESOLUTION (
    resolution_id INT PRIMARY KEY AUTO_INCREMENT,
    incident_id INT UNIQUE NOT NULL,
    technician_id INT NOT NULL,
    resolution_details TEXT NOT NULL,
    resolved_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (incident_id)
    REFERENCES INCIDENT(incident_id),

    FOREIGN KEY (technician_id)
    REFERENCES TECHNICIAN(technician_id)
);

CREATE TABLE FEEDBACK (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    incident_id INT UNIQUE NOT NULL,
    user_id INT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comments TEXT,
    submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (incident_id)
    REFERENCES INCIDENT(incident_id),

    FOREIGN KEY (user_id)
    REFERENCES USER(user_id)
);

CREATE TABLE AUDIT_LOG (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    action VARCHAR(100),
    table_name VARCHAR(100),
    record_id INT,
    old_value TEXT,
    new_value TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES USER(user_id)
);

show tables;


ALTER TABLE INCIDENT
ADD COLUMN assigned_technician_id INT NULL,
ADD CONSTRAINT fk_incident_technician
FOREIGN KEY (assigned_technician_id)
REFERENCES TECHNICIAN(technician_id);

ALTER TABLE INCIDENT_HISTORY
ADD COLUMN old_technician_id INT NULL,
ADD COLUMN new_technician_id INT NULL,
ADD FOREIGN KEY (old_technician_id)
REFERENCES TECHNICIAN(technician_id),
ADD FOREIGN KEY (new_technician_id)
REFERENCES TECHNICIAN(technician_id);

use helpdesk_db;
SHOW TABLES;

SELECT * FROM INCIDENT LIMIT 10;

SELECT * FROM TECHNICIAN;



SELECT
    i.incident_id,
    i.ticket_number,
    i.subject,
    u.name AS reported_by,
    c.category_name,
    p.priority_name,
    s.status_name
FROM INCIDENT i
JOIN USER u
    ON i.user_id = u.user_id
JOIN INCIDENT_CATEGORY c
    ON i.category_id = c.category_id
JOIN PRIORITY p
    ON i.priority_id = p.priority_id
JOIN INCIDENT_STATUS s
    ON i.status_id = s.status_id
LIMIT 10;

SELECT
    p.priority_name,
    COUNT(i.incident_id) AS total_incidents
FROM INCIDENT i
JOIN PRIORITY p
    ON i.priority_id = p.priority_id
GROUP BY p.priority_id, p.priority_name
HAVING COUNT(i.incident_id) > 0
ORDER BY total_incidents DESC;

SELECT
    incident_id,
    ticket_number,
    subject,
    priority_id
FROM INCIDENT
WHERE priority_id = (
    SELECT priority_id
    FROM PRIORITY
    WHERE priority_name = 'Critical'
);

SELECT
    ticket_number,
    subject,
    priority_id,
    DENSE_RANK() OVER (
        ORDER BY priority_id DESC
    ) AS priority_rank
FROM INCIDENT;

SELECT * FROM Open_Incidents;

SELECT * FROM SLA_Monitoring;



SHOW INDEX FROM INCIDENT;

EXPLAIN
SELECT *
FROM INCIDENT
WHERE status_id = 1;

CALL GetIncidentDetails('INC-1008');

CALL GetIncidentsByPriority('High');

SELECT GetResponseTime('High') AS response_time;

SHOW TRIGGERS FROM helpdesk_db;

SELECT *
FROM AUDIT_LOG
ORDER BY log_id DESC
LIMIT 10;

SELECT
    history_id,
    incident_id,
    changed_by,
    old_technician_id,
    new_technician_id,
    remarks,
    changed_at
FROM INCIDENT_HISTORY
ORDER BY history_id DESC
LIMIT 10;

START TRANSACTION;

UPDATE INCIDENT
SET description = CONCAT(
    COALESCE(description, ''),
    ' [Commit test]'
)
WHERE incident_id = 1;

SELECT incident_id, description
FROM INCIDENT
WHERE incident_id = 1;

COMMIT;


START TRANSACTION;

UPDATE INCIDENT
SET description = CONCAT(
    COALESCE(description, ''),
    ' [Rollback test]'
)
WHERE incident_id = 1;

SELECT incident_id, description
FROM INCIDENT
WHERE incident_id = 1;

ROLLBACK;

SELECT incident_id, description
FROM INCIDENT
WHERE incident_id = 1;


START TRANSACTION;

UPDATE INCIDENT
SET description = CONCAT(
    COALESCE(description, ''),
    ' [Savepoint test]'
)
WHERE incident_id = 1;

SAVEPOINT sp1;

UPDATE INCIDENT
SET description = CONCAT(
    COALESCE(description, ''),
    ' [After savepoint]'
)
WHERE incident_id = 1;

ROLLBACK TO sp1;

SELECT incident_id, description
FROM INCIDENT
WHERE incident_id = 1;

ROLLBACK;


START TRANSACTION;

SELECT *
FROM INCIDENT
WHERE incident_id = 1
FOR UPDATE;

COMMIT;


SELECT
    user,
    host
FROM mysql.user
WHERE user IN ('hd_admin', 'hd_agent', 'hd_viewer');


SELECT incident_id, ticket_number, user_id, subject
FROM INCIDENT
WHERE user_id != 21
LIMIT 5;

SELECT incident_id, ticket_number, user_id, subject
FROM INCIDENT
WHERE incident_id = 43;
