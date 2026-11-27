use helpdesk_db;
INSERT INTO DEPARTMENT
(department_name, description)
VALUES
('IT', 'Information Technology Department'),
('HR', 'Human Resources Department'),
('Finance', 'Finance and Accounting Department'),
('Marketing', 'Marketing and Communications Department'),
('Operations', 'Business Operations Department'),
('Sales', 'Sales and Business Development Department');

INSERT INTO ROLE
(role_name, description)
VALUES
('Employee', 'Can create and track support tickets'),
('Helpdesk Agent', 'Can review and assign support tickets'),
('Technician', 'Can investigate and resolve incidents'),
('IT Manager', 'Can monitor teams and escalations'),
('Administrator', 'Can manage system configurations and users');

INSERT INTO INCIDENT_CATEGORY
(category_name, description)
VALUES
('Hardware', 'Physical computer and device issues'),
('Software', 'Application and software problems'),
('Network', 'Internet and connectivity issues'),
('Security', 'Security-related incidents'),
('Access/Login', 'Account and authentication problems'),
('Email', 'Corporate email-related issues'),
('Printer', 'Printer and printing issues');

INSERT INTO PRIORITY
(priority_name, response_time_hours, resolution_time_hours)
VALUES
('Low', 24, 72),
('Medium', 8, 24),
('High', 2, 8),
('Critical', 1, 4);

INSERT INTO INCIDENT_STATUS
(status_name, description)
VALUES
('Open', 'Newly created incident'),
('Assigned', 'Incident assigned to a technician'),
('In Progress', 'Technician is investigating the issue'),
('Pending', 'Waiting for additional information'),
('Resolved', 'Issue has been resolved'),
('Closed', 'Incident has been closed'),
('Escalated', 'Incident has been escalated');

SELECT * FROM DEPARTMENT;

SELECT * FROM ROLE;

SELECT * FROM INCIDENT_CATEGORY;

SELECT * FROM PRIORITY;

SELECT * FROM INCIDENT_STATUS;

SELECT COUNT(*) FROM ROLE;
SELECT COUNT(*) FROM INCIDENT_CATEGORY;

USE helpdesk_db;

INSERT INTO USER
(name, email, phone, department_id, role_id, password_hash)
VALUES
-- Employees (role_id = 1)
('Rahul Sharma', 'rahul@company.com', '9876500001', 2, 1, SHA2('DemoPass101', 256)),
('Priya Verma', 'priya@company.com', '9876500002', 3, 1, SHA2('DemoPass102', 256)),
('Aman Singh', 'aman@company.com', '9876500003', 4, 1, SHA2('DemoPass103', 256)),
('Neha Kapoor', 'neha@company.com', '9876500004', 5, 1, SHA2('DemoPass104', 256)),
('Rohan Mehta', 'rohan@company.com', '9876500005', 6, 1, SHA2('DemoPass105', 256)),
('Sneha Gupta', 'sneha@company.com', '9876500006', 2, 1, SHA2('DemoPass106', 256)),
('Arjun Malhotra', 'arjun@company.com', '9876500007', 3, 1, SHA2('DemoPass107', 256)),
('Kavita Rao', 'kavita@company.com', '9876500008', 4, 1, SHA2('DemoPass108', 256)),
('Vikram Das', 'vikram@company.com', '9876500009', 5, 1, SHA2('DemoPass109', 256)),
('Ananya Roy', 'ananya@company.com', '9876500010', 6, 1, SHA2('DemoPass110', 256)),

-- Helpdesk Agents (role_id = 2)
('Karan Malhotra', 'karan@company.com', '9876500011', 1, 2, SHA2('DemoPass111', 256)),
('Meera Joshi', 'meera@company.com', '9876500012', 1, 2, SHA2('DemoPass112', 256)),
('Sahil Khanna', 'sahil@company.com', '9876500013', 1, 2, SHA2('DemoPass113', 256)),

-- Technicians (role_id = 3)
('Aditya Nair', 'aditya@company.com', '9876500014', 1, 3, SHA2('DemoPass114', 256)),
('Pooja Menon', 'pooja@company.com', '9876500015', 1, 3, SHA2('DemoPass115', 256)),
('Dev Patel', 'dev@company.com', '9876500016', 1, 3, SHA2('DemoPass116', 256)),
('Ishita Sen', 'ishita@company.com', '9876500017', 1, 3, SHA2('DemoPass117', 256)),

-- IT Managers (role_id = 4)
('Rajiv Khanna', 'rajiv@company.com', '9876500018', 1, 4, SHA2('DemoPass118', 256)),
('Simran Kaur', 'simran@company.com', '9876500019', 1, 4, SHA2('DemoPass119', 256)),

-- Administrator (role_id = 5)
('Nitin Arora', 'nitin@company.com', '9876500020', 1, 5, SHA2('DemoPass120', 256));

SELECT COUNT(*) AS total_users
FROM USER;

SELECT
    u.user_id,
    u.name,
    u.email,
    d.department_name,
    r.role_name
FROM USER u
JOIN DEPARTMENT d
    ON u.department_id = d.department_id
JOIN ROLE r
    ON u.role_id = r.role_id
ORDER BY u.user_id;

INSERT INTO SUPPORT_TEAM
(team_name, description, manager_id)
VALUES
(
    'Network Support',
    'Handles network and connectivity issues',
    (SELECT user_id FROM USER WHERE email = 'rajiv@company.com')
),
(
    'Hardware Support',
    'Handles computer and hardware problems',
    (SELECT user_id FROM USER WHERE email = 'rajiv@company.com')
),
(
    'Software Support',
    'Handles software and application issues',
    (SELECT user_id FROM USER WHERE email = 'simran@company.com')
),
(
    'Security Support',
    'Handles cybersecurity and access issues',
    (SELECT user_id FROM USER WHERE email = 'simran@company.com')
);

INSERT INTO TECHNICIAN
(user_id, team_id, specialization, availability_status)
VALUES
(
    (SELECT user_id FROM USER WHERE email = 'aditya@company.com'),
    (SELECT team_id FROM SUPPORT_TEAM WHERE team_name = 'Network Support'),
    'Network troubleshooting',
    'Available'
),
(
    (SELECT user_id FROM USER WHERE email = 'pooja@company.com'),
    (SELECT team_id FROM SUPPORT_TEAM WHERE team_name = 'Hardware Support'),
    'Hardware repair',
    'Available'
),
(
    (SELECT user_id FROM USER WHERE email = 'dev@company.com'),
    (SELECT team_id FROM SUPPORT_TEAM WHERE team_name = 'Software Support'),
    'Software troubleshooting',
    'Available'
),
(
    (SELECT user_id FROM USER WHERE email = 'ishita@company.com'),
    (SELECT team_id FROM SUPPORT_TEAM WHERE team_name = 'Security Support'),
    'Cybersecurity',
    'Available'
);

SELECT
    t.technician_id,
    u.name AS technician_name,
    t.specialization,
    s.team_name,
    m.name AS team_manager
FROM TECHNICIAN t
JOIN USER u ON t.user_id = u.user_id
JOIN SUPPORT_TEAM s ON t.team_id = s.team_id
JOIN USER m ON s.manager_id = m.user_id;

SELECT COUNT(*) FROM SUPPORT_TEAM;

SELECT COUNT(*) FROM TECHNICIAN;

INSERT INTO SLA
(sla_name, priority_id, response_time_hours,
 resolution_time_hours, is_active)
VALUES
(
    'SLA-Low',
    (SELECT priority_id FROM PRIORITY
     WHERE priority_name = 'Low'),
    24, 72, TRUE
),
(
    'SLA-Medium',
    (SELECT priority_id FROM PRIORITY
     WHERE priority_name = 'Medium'),
    8, 24, TRUE
),
(
    'SLA-High',
    (SELECT priority_id FROM PRIORITY
     WHERE priority_name = 'High'),
    2, 8, TRUE
),
(
    'SLA-Critical',
    (SELECT priority_id FROM PRIORITY
     WHERE priority_name = 'Critical'),
    1, 4, TRUE
);

INSERT INTO SERVICE
(service_name, description, team_id, service_status)
VALUES
(
    'Corporate Wi-Fi',
    'Company wireless network service',
    (SELECT team_id FROM SUPPORT_TEAM
     WHERE team_name = 'Network Support'),
    'Active'
),
(
    'VPN Access',
    'Remote network access service',
    (SELECT team_id FROM SUPPORT_TEAM
     WHERE team_name = 'Network Support'),
    'Active'
),
(
    'Hardware Maintenance',
    'Computer and hardware maintenance service',
    (SELECT team_id FROM SUPPORT_TEAM
     WHERE team_name = 'Hardware Support'),
    'Active'
),
(
    'Business Applications',
    'Internal business software applications',
    (SELECT team_id FROM SUPPORT_TEAM
     WHERE team_name = 'Software Support'),
    'Active'
),
(
    'Endpoint Security',
    'Endpoint protection and security service',
    (SELECT team_id FROM SUPPORT_TEAM
     WHERE team_name = 'Security Support'),
    'Active'
);

SELECT * FROM SLA;

SELECT * FROM SERVICE;

SELECT
    s.sla_name,
    p.priority_name,
    s.response_time_hours,
    s.resolution_time_hours
FROM SLA s
JOIN PRIORITY p
ON s.priority_id = p.priority_id;

SELECT
    s.service_name,
    t.team_name
FROM SERVICE s
JOIN SUPPORT_TEAM t
ON s.team_id = t.team_id;

USE helpdesk_db;

INSERT INTO ASSET
(asset_tag, asset_name, asset_type, serial_number,
 assigned_user_id, department_id, purchase_date, asset_status)
VALUES

('AST-1001', 'Dell Latitude 5420', 'Laptop', 'DELL-001',
 (SELECT user_id FROM USER WHERE email='rahul@company.com'), 2, '2025-01-15', 'Active'),

('AST-1002', 'HP EliteBook 840', 'Laptop', 'HP-001',
 (SELECT user_id FROM USER WHERE email='priya@company.com'), 3, '2024-11-20', 'Active'),

('AST-1003', 'Lenovo ThinkPad E14', 'Laptop', 'LEN-001',
 (SELECT user_id FROM USER WHERE email='aman@company.com'), 4, '2025-02-10', 'Active'),

('AST-1004', 'Dell OptiPlex 7090', 'Desktop', 'DELL-002',
 (SELECT user_id FROM USER WHERE email='neha@company.com'), 5, '2024-09-12', 'Active'),

('AST-1005', 'HP LaserJet Pro', 'Printer', 'HP-002',
 (SELECT user_id FROM USER WHERE email='rohan@company.com'), 6, '2024-06-18', 'Active'),

('AST-1006', 'Cisco Router 2900', 'Router', 'CISCO-001',
 NULL, 1, '2023-08-10', 'Active'),

('AST-1007', 'Dell PowerEdge Server', 'Server', 'DELL-003',
 NULL, 1, '2023-04-05', 'Active'),

('AST-1008', 'Logitech Webcam', 'Accessory', 'LOG-001',
 (SELECT user_id FROM USER WHERE email='sneha@company.com'), 2, '2025-03-01', 'Active'),

('AST-1009', 'HP ProDesk 600', 'Desktop', 'HP-003',
 (SELECT user_id FROM USER WHERE email='arjun@company.com'), 3, '2024-12-10', 'Active'),

('AST-1010', 'Lenovo ThinkCentre', 'Desktop', 'LEN-002',
 (SELECT user_id FROM USER WHERE email='kavita@company.com'), 4, '2024-07-22', 'Active'),

('AST-1011', 'Canon ImageRunner', 'Printer', 'CANON-001',
 NULL, 5, '2023-10-15', 'Active'),

('AST-1012', 'Cisco Switch 2960', 'Network Device', 'CISCO-002',
 NULL, 1, '2023-05-20', 'Active'),

('AST-1013', 'Acer Aspire 5', 'Laptop', 'ACER-001',
 (SELECT user_id FROM USER WHERE email='vikram@company.com'), 5, '2025-01-30', 'Active'),

('AST-1014', 'Dell Latitude 5520', 'Laptop', 'DELL-004',
 (SELECT user_id FROM USER WHERE email='ananya@company.com'), 6, '2024-10-11', 'Under Maintenance'),

('AST-1015', 'HP ProLiant Server', 'Server', 'HP-004',
 NULL, 1, '2022-12-01', 'Active');
 
 SELECT COUNT(*) AS total_assets
FROM ASSET;

SELECT
    a.asset_tag,
    a.asset_name,
    a.asset_type,
    u.name AS assigned_employee,
    d.department_name,
    a.asset_status
FROM ASSET a
LEFT JOIN USER u
    ON a.assigned_user_id = u.user_id
LEFT JOIN DEPARTMENT d
    ON a.department_id = d.department_id;
    
 USE helpdesk_db;

INSERT INTO PROBLEM
(problem_title, description, root_cause, problem_status, created_at)
VALUES
('Recurring Wi-Fi Disconnections',
 'Multiple employees are experiencing frequent Wi-Fi disconnections.',
 'Faulty network access point configuration.',
 'Open', '2026-10-20 09:00:00'),

('Printer Paper Jam Issue',
 'Office printer repeatedly reports paper jams.',
 'Worn-out paper feed rollers.',
 'Under Investigation', '2026-10-21 10:30:00'),

('Application Login Failure',
 'Employees cannot log in to the internal business application.',
 'Authentication service configuration error.',
 'Open', '2026-10-22 11:00:00'),

('VPN Connection Failure',
 'Remote employees are unable to establish VPN connections.',
 'VPN gateway certificate issue.',
 'Resolved', '2026-10-23 08:30:00'),

('Slow Network Performance',
 'Users across departments are reporting slow network speeds.',
 'Network bandwidth congestion.',
 'Under Investigation', '2026-10-24 14:00:00');
 
 SELECT * FROM PROBLEM;
 SELECT COUNT(*) AS total_problems
FROM PROBLEM;

USE helpdesk_db;

INSERT INTO INCIDENT
(ticket_number, user_id, category_id, priority_id, status_id,
 subject, description, created_at, updated_at, assigned_technician_id)
VALUES

('INC-1001',
 (SELECT user_id FROM USER WHERE email='rahul@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Network'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='High'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='In Progress'),
 'Wi-Fi disconnecting frequently',
 'Office Wi-Fi disconnects several times during the day.',
 '2026-10-20 09:00:00', '2026-10-20 10:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='aditya@company.com'))),

('INC-1002',
 (SELECT user_id FROM USER WHERE email='priya@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Hardware'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Medium'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Assigned'),
 'Laptop overheating',
 'Laptop becomes unusually hot during normal usage.',
 '2026-10-20 10:00:00', '2026-10-20 10:30:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='pooja@company.com'))),

('INC-1003',
 (SELECT user_id FROM USER WHERE email='aman@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Software'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='High'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Open'),
 'Business application crashing',
 'Internal business application closes unexpectedly.',
 '2026-10-20 11:00:00', '2026-10-20 11:00:00', NULL),

('INC-1004',
 (SELECT user_id FROM USER WHERE email='neha@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Access/Login'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Critical'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='In Progress'),
 'Unable to access company account',
 'Employee cannot access the company account.',
 '2026-10-20 12:00:00', '2026-10-20 12:30:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='ishita@company.com'))),

('INC-1005',
 (SELECT user_id FROM USER WHERE email='rohan@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Printer'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Low'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Resolved'),
 'Printer paper jam',
 'Printer repeatedly shows a paper jam warning.',
 '2026-10-20 13:00:00', '2026-10-20 15:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='pooja@company.com'))),

('INC-1006',
 (SELECT user_id FROM USER WHERE email='sneha@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Email'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Medium'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Open'),
 'Emails not syncing',
 'New emails are not appearing in the desktop email client.',
 '2026-10-21 09:00:00', '2026-10-21 09:00:00', NULL),

('INC-1007',
 (SELECT user_id FROM USER WHERE email='arjun@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Network'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='High'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Assigned'),
 'Slow network connection',
 'Network speed is very slow in the department.',
 '2026-10-21 10:00:00', '2026-10-21 10:30:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='aditya@company.com'))),

('INC-1008',
 (SELECT user_id FROM USER WHERE email='kavita@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Hardware'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Medium'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='In Progress'),
 'Desktop not starting',
 'Desktop computer does not power on.',
 '2026-10-21 11:00:00', '2026-10-21 11:30:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='pooja@company.com'))),

('INC-1009',
 (SELECT user_id FROM USER WHERE email='vikram@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Security'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Critical'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Escalated'),
 'Suspicious login activity',
 'Unrecognized login attempts detected on the company account.',
 '2026-10-21 12:00:00', '2026-10-21 12:30:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='ishita@company.com'))),

('INC-1010',
 (SELECT user_id FROM USER WHERE email='ananya@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Software'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Low'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Closed'),
 'Software update request',
 'Request to update installed office software.',
 '2026-10-21 13:00:00', '2026-10-22 09:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='dev@company.com'))),

('INC-1011',
 (SELECT user_id FROM USER WHERE email='rahul@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Access/Login'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='High'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Resolved'),
 'Password reset required',
 'Employee forgot the company account password.',
 '2026-10-22 09:00:00', '2026-10-22 10:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='ishita@company.com'))),

('INC-1012',
 (SELECT user_id FROM USER WHERE email='priya@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Email'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Medium'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Pending'),
 'Unable to send attachments',
 'Email attachments fail to upload when sending messages.',
 '2026-10-22 10:00:00', '2026-10-22 11:00:00', NULL),

('INC-1013',
 (SELECT user_id FROM USER WHERE email='aman@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Network'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Critical'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='In Progress'),
 'Office network unavailable',
 'Entire office floor has lost network connectivity.',
 '2026-10-22 11:00:00', '2026-10-22 11:15:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='aditya@company.com'))),

('INC-1014',
 (SELECT user_id FROM USER WHERE email='neha@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Hardware'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Low'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Resolved'),
 'Keyboard keys not working',
 'Several keys on the employee keyboard are unresponsive.',
 '2026-10-22 12:00:00', '2026-10-22 14:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='pooja@company.com'))),

('INC-1015',
 (SELECT user_id FROM USER WHERE email='rohan@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Printer'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Medium'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Assigned'),
 'Printer not responding',
 'Network printer does not respond to print requests.',
 '2026-10-22 13:00:00', '2026-10-22 13:30:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='pooja@company.com'))),

('INC-1016',
 (SELECT user_id FROM USER WHERE email='sneha@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Software'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='High'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Resolved'),
 'Application installation failure',
 'The required business application fails during installation.',
 '2026-10-23 09:00:00', '2026-10-23 11:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='dev@company.com'))),

('INC-1017',
 (SELECT user_id FROM USER WHERE email='arjun@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Security'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Critical'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Escalated'),
 'Possible malware detection',
 'Endpoint security software detected suspicious activity.',
 '2026-10-23 10:00:00', '2026-10-23 10:30:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='ishita@company.com'))),

('INC-1018',
 (SELECT user_id FROM USER WHERE email='kavita@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Access/Login'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Medium'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Closed'),
 'VPN access request',
 'Employee needs VPN access for remote work.',
 '2026-10-23 11:00:00', '2026-10-24 09:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='aditya@company.com'))),

('INC-1019',
 (SELECT user_id FROM USER WHERE email='vikram@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Network'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Low'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Open'),
 'Intermittent network issue',
 'Network connectivity drops occasionally.',
 '2026-10-23 12:00:00', '2026-10-23 12:00:00', NULL),

('INC-1020',
 (SELECT user_id FROM USER WHERE email='ananya@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Hardware'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='High'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Resolved'),
 'Laptop battery draining quickly',
 'Laptop battery loses charge unusually fast.',
 '2026-10-23 13:00:00', '2026-10-23 15:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='pooja@company.com'))),

('INC-1021',
 (SELECT user_id FROM USER WHERE email='rahul@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Email'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Medium'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='In Progress'),
 'Email account locked',
 'Employee email account is locked after repeated login attempts.',
 '2026-10-24 09:00:00', '2026-10-24 09:30:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='dev@company.com'))),

('INC-1022',
 (SELECT user_id FROM USER WHERE email='priya@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Software'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Low'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Closed'),
 'Request for software configuration',
 'Employee requests configuration changes in office software.',
 '2026-10-24 10:00:00', '2026-10-25 09:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='dev@company.com'))),

('INC-1023',
 (SELECT user_id FROM USER WHERE email='aman@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Network'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='High'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Assigned'),
 'VPN connection unstable',
 'VPN connection disconnects during remote sessions.',
 '2026-10-24 11:00:00', '2026-10-24 11:30:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='aditya@company.com'))),

('INC-1024',
 (SELECT user_id FROM USER WHERE email='neha@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Printer'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Low'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Open'),
 'Printer toner replacement',
 'Printer toner is low and needs replacement.',
 '2026-10-24 12:00:00', '2026-10-24 12:00:00', NULL),

('INC-1025',
 (SELECT user_id FROM USER WHERE email='rohan@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Security'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Critical'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Resolved'),
 'Suspicious email received',
 'Employee received a suspicious email containing an unknown link.',
 '2026-10-24 13:00:00', '2026-10-24 14:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='ishita@company.com'))),

('INC-1026',
 (SELECT user_id FROM USER WHERE email='sneha@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Access/Login'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Medium'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Pending'),
 'Shared folder access denied',
 'Employee cannot access a shared departmental folder.',
 '2026-10-25 09:00:00', '2026-10-25 09:30:00', NULL),

('INC-1027',
 (SELECT user_id FROM USER WHERE email='arjun@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Hardware'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='High'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='In Progress'),
 'Monitor display flickering',
 'External monitor flickers during normal operation.',
 '2026-10-25 10:00:00', '2026-10-25 10:30:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='pooja@company.com'))),

('INC-1028',
 (SELECT user_id FROM USER WHERE email='kavita@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Software'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Medium'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Resolved'),
 'Office application not opening',
 'Office application fails to launch on the desktop.',
 '2026-10-25 11:00:00', '2026-10-25 13:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='dev@company.com'))),

('INC-1029',
 (SELECT user_id FROM USER WHERE email='vikram@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Network'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='High'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Escalated'),
 'Network outage in operations',
 'Operations department has lost access to network services.',
 '2026-10-25 12:00:00', '2026-10-25 12:30:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='aditya@company.com'))),

('INC-1030',
 (SELECT user_id FROM USER WHERE email='ananya@company.com'),
 (SELECT category_id FROM INCIDENT_CATEGORY WHERE category_name='Email'),
 (SELECT priority_id FROM PRIORITY WHERE priority_name='Low'),
 (SELECT status_id FROM INCIDENT_STATUS WHERE status_name='Closed'),
 'Email signature update',
 'Employee requests an update to their email signature.',
 '2026-10-25 13:00:00', '2026-10-26 09:00:00',
 (SELECT technician_id FROM TECHNICIAN WHERE user_id=(SELECT user_id FROM USER WHERE email='dev@company.com')));
 
 SELECT COUNT(*) AS total_incidents
FROM INCIDENT;

SELECT
    i.ticket_number,
    u.name AS reported_by,
    c.category_name,
    p.priority_name,
    s.status_name,
    t.technician_id,
    i.subject
FROM INCIDENT i
JOIN USER u ON i.user_id = u.user_id
JOIN INCIDENT_CATEGORY c ON i.category_id = c.category_id
JOIN PRIORITY p ON i.priority_id = p.priority_id
JOIN INCIDENT_STATUS s ON i.status_id = s.status_id
LEFT JOIN TECHNICIAN t
    ON i.assigned_technician_id = t.technician_id;
    
 INSERT INTO SLA_TRACKING
(
    incident_id,
    sla_id,
    response_due_at,
    resolution_due_at,
    first_response_at,
    resolved_at,
    response_breached,
    resolution_breached
)
SELECT
    i.incident_id,
    sl.sla_id,
    DATE_ADD(i.created_at, INTERVAL sl.response_time_hours HOUR),
    DATE_ADD(i.created_at, INTERVAL sl.resolution_time_hours HOUR),

    CASE
        WHEN s.status_name IN ('Assigned', 'In Progress', 'Pending', 'Resolved', 'Closed', 'Escalated')
        THEN DATE_ADD(i.created_at, INTERVAL 1 HOUR)
        ELSE NULL
    END,

    CASE
        WHEN s.status_name IN ('Resolved', 'Closed')
        THEN DATE_ADD(i.created_at, INTERVAL 3 HOUR)
        ELSE NULL
    END,

    FALSE,
    FALSE

FROM INCIDENT i
JOIN PRIORITY p ON i.priority_id = p.priority_id
JOIN SLA sl ON sl.priority_id = p.priority_id
JOIN INCIDENT_STATUS s ON i.status_id = s.status_id;

SELECT COUNT(*) AS total_sla_records
FROM SLA_TRACKING;

SELECT
    i.ticket_number,
    p.priority_name,
    sl.sla_name,
    st.response_due_at,
    st.resolution_due_at,
    st.first_response_at,
    st.resolved_at
FROM SLA_TRACKING st
JOIN INCIDENT i ON st.incident_id = i.incident_id
JOIN SLA sl ON st.sla_id = sl.sla_id
JOIN PRIORITY p ON i.priority_id = p.priority_id
ORDER BY i.incident_id;

USE helpdesk_db;

INSERT INTO INCIDENT_HISTORY
(
    incident_id,
    changed_by,
    old_status_id,
    new_status_id,
    remarks,
    changed_at,
    old_technician_id,
    new_technician_id
)
SELECT
    i.incident_id,
    (SELECT user_id FROM USER WHERE email = 'karan@company.com'),
    1,
    i.status_id,
    'Incident reviewed and processed by helpdesk agent.',
    DATE_ADD(i.created_at, INTERVAL 30 MINUTE),
    NULL,
    i.assigned_technician_id
FROM INCIDENT i
WHERE i.incident_id BETWEEN 1 AND 20

UNION ALL

SELECT
    i.incident_id,
    (SELECT user_id FROM USER WHERE email = 'rajiv@company.com'),
    1,
    i.status_id,
    'Incident status reviewed by IT management.',
    DATE_ADD(i.created_at, INTERVAL 2 HOUR),
    NULL,
    i.assigned_technician_id
FROM INCIDENT i
WHERE i.incident_id BETWEEN 1 AND 20;

SELECT COUNT(*) AS total_history_records
FROM INCIDENT_HISTORY;

SELECT
    i.ticket_number,
    u.name AS changed_by,
    old_s.status_name AS old_status,
    new_s.status_name AS new_status,
    h.remarks,
    h.changed_at
FROM INCIDENT_HISTORY h
JOIN INCIDENT i ON h.incident_id = i.incident_id
JOIN USER u ON h.changed_by = u.user_id
LEFT JOIN INCIDENT_STATUS old_s
    ON h.old_status_id = old_s.status_id
JOIN INCIDENT_STATUS new_s
    ON h.new_status_id = new_s.status_id
ORDER BY h.incident_id, h.changed_at;

USE helpdesk_db;

INSERT INTO ESCALATION
(incident_id, escalated_by, escalation_level, reason, escalated_at, status)
SELECT
    i.incident_id,
    (SELECT user_id FROM USER WHERE email = 'rajiv@company.com'),
    CASE
        WHEN i.priority_id = 4 THEN 3
        ELSE 2
    END,
    CONCAT('Escalated for management review: ', i.subject),
    DATE_ADD(i.created_at, INTERVAL 1 HOUR),
    'Open'
FROM INCIDENT i
WHERE i.status_id = (
    SELECT status_id
    FROM INCIDENT_STATUS
    WHERE status_name = 'Escalated'
);

SELECT COUNT(*) AS total_escalations
FROM ESCALATION;

SELECT
    e.escalation_id,
    i.ticket_number,
    u.name AS escalated_by,
    e.escalation_level,
    e.reason,
    e.status
FROM ESCALATION e
JOIN INCIDENT i ON e.incident_id = i.incident_id
JOIN USER u ON e.escalated_by = u.user_id;

USE helpdesk_db;

INSERT INTO RESOLUTION
(incident_id, technician_id, resolution_details, resolved_at)
SELECT
    i.incident_id,
    i.assigned_technician_id,
    CONCAT('Issue resolved: ', i.subject),
    i.updated_at
FROM INCIDENT i
JOIN INCIDENT_STATUS s
    ON i.status_id = s.status_id
WHERE s.status_name IN ('Resolved', 'Closed')
AND i.assigned_technician_id IS NOT NULL;

SELECT COUNT(*) AS total_resolutions
FROM RESOLUTION;

SELECT
    i.ticket_number,
    u.name AS technician_name,
    r.resolution_details,
    r.resolved_at
FROM RESOLUTION r
JOIN INCIDENT i ON r.incident_id = i.incident_id
JOIN TECHNICIAN t ON r.technician_id = t.technician_id
JOIN USER u ON t.user_id = u.user_id;

SELECT
    i.ticket_number,
    s.status_name,
    i.assigned_technician_id
FROM INCIDENT i
JOIN INCIDENT_STATUS s
    ON i.status_id = s.status_id
WHERE s.status_name IN ('Resolved', 'Closed')
ORDER BY i.incident_id;

USE helpdesk_db;

INSERT INTO FEEDBACK
(incident_id, user_id, rating, comments, submitted_at)
SELECT
    i.incident_id,
    i.user_id,
    CASE
        WHEN MOD(i.incident_id, 3) = 0 THEN 5
        WHEN MOD(i.incident_id, 3) = 1 THEN 4
        ELSE 3
    END,
    CASE
        WHEN MOD(i.incident_id, 3) = 0 THEN 'Excellent support and quick resolution.'
        WHEN MOD(i.incident_id, 3) = 1 THEN 'Good service. The issue was resolved.'
        ELSE 'Issue resolved, but response could have been faster.'
    END,
    DATE_ADD(r.resolved_at, INTERVAL 1 DAY)
FROM RESOLUTION r
JOIN INCIDENT i ON r.incident_id = i.incident_id;

SELECT COUNT(*) AS total_feedback
FROM FEEDBACK;

SELECT
    i.ticket_number,
    u.name AS employee_name,
    f.rating,
    f.comments,
    f.submitted_at
FROM FEEDBACK f
JOIN INCIDENT i ON f.incident_id = i.incident_id
JOIN USER u ON f.user_id = u.user_id
ORDER BY f.feedback_id;

USE helpdesk_db;

INSERT INTO AUDIT_LOG
(user_id, action, table_name, record_id, old_value, new_value, created_at)
SELECT
    CASE
        WHEN MOD(i.incident_id, 2) = 0
        THEN (SELECT user_id FROM USER WHERE email = 'karan@company.com')
        ELSE (SELECT user_id FROM USER WHERE email = 'meera@company.com')
    END,
    CASE
        WHEN MOD(i.incident_id, 3) = 0 THEN 'UPDATE'
        WHEN MOD(i.incident_id, 3) = 1 THEN 'ASSIGN'
        ELSE 'STATUS_CHANGE'
    END,
    'INCIDENT',
    i.incident_id,
    'Previous incident state',
    CONCAT('Current subject: ', i.subject),
    DATE_ADD(i.created_at, INTERVAL 1 HOUR)
FROM INCIDENT i
WHERE i.incident_id BETWEEN 1 AND 25;

SELECT COUNT(*) AS total_audit_logs
FROM AUDIT_LOG;

SELECT
    a.log_id,
    u.name AS performed_by,
    a.action,
    a.table_name,
    a.record_id,
    a.old_value,
    a.new_value,
    a.created_at
FROM AUDIT_LOG a
LEFT JOIN USER u ON a.user_id = u.user_id
ORDER BY a.log_id;

USE helpdesk_db;

INSERT INTO INCIDENT_ASSET (incident_id, asset_id)
VALUES
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1001'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1006')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1001'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1012')),

((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1002'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1002')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1003'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1003')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1004'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1004')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1005'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1005')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1006'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1008')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1007'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1012')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1008'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1009')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1009'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1007')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1010'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1010')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1011'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1001')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1012'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1002')),

((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1013'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1012')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1013'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1006')),

((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1014'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1004')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1015'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1011')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1016'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1008')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1017'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1015')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1018'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1006')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1019'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1012')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1020'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1013')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1021'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1001')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1022'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1009')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1023'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1006')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1024'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1005')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1025'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1014')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1026'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1007')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1027'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1010')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1028'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1009')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1029'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1012')),
((SELECT incident_id FROM INCIDENT WHERE ticket_number='INC-1030'), (SELECT asset_id FROM ASSET WHERE asset_tag='AST-1013'));

SELECT COUNT(*) AS total_incident_assets
FROM INCIDENT_ASSET;

SELECT
    i.ticket_number,
    i.subject,
    a.asset_tag,
    a.asset_name
FROM INCIDENT_ASSET ia
JOIN INCIDENT i ON ia.incident_id = i.incident_id
JOIN ASSET a ON ia.asset_id = a.asset_id
ORDER BY i.ticket_number;

USE helpdesk_db;

INSERT INTO INCIDENT_SERVICE (incident_id, service_id)
SELECT
    i.incident_id,
    s.service_id
FROM INCIDENT i
JOIN INCIDENT_CATEGORY c
    ON i.category_id = c.category_id
JOIN SERVICE s
    ON s.service_name =
    CASE
        WHEN c.category_name = 'Network' THEN 'Corporate Wi-Fi'
        WHEN c.category_name = 'Hardware' THEN 'Hardware Maintenance'
        WHEN c.category_name = 'Software' THEN 'Business Applications'
        WHEN c.category_name = 'Security' THEN 'Endpoint Security'
        WHEN c.category_name = 'Access/Login' THEN 'VPN Access'
        WHEN c.category_name = 'Email' THEN 'Business Applications'
        WHEN c.category_name = 'Printer' THEN 'Hardware Maintenance'
    END;
    
SELECT COUNT(*) AS total_incident_services
FROM INCIDENT_SERVICE;

SELECT
    i.ticket_number,
    i.subject,
    c.category_name,
    s.service_name
FROM INCIDENT_SERVICE ins
JOIN INCIDENT i ON ins.incident_id = i.incident_id
JOIN INCIDENT_CATEGORY c ON i.category_id = c.category_id
JOIN SERVICE s ON ins.service_id = s.service_id
ORDER BY i.ticket_number;

USE helpdesk_db;

INSERT INTO INCIDENT_PROBLEM (incident_id, problem_id)
SELECT
    i.incident_id,
    p.problem_id
FROM INCIDENT i
JOIN INCIDENT_CATEGORY c
    ON i.category_id = c.category_id
JOIN PROBLEM p
    ON p.problem_title =
    CASE
        WHEN c.category_name = 'Network'
             AND i.subject LIKE '%VPN%'
            THEN 'VPN Connection Failure'

        WHEN c.category_name = 'Network'
            THEN 'Recurring Wi-Fi Disconnections'

        WHEN c.category_name = 'Printer'
            THEN 'Printer Paper Jam Issue'

        WHEN c.category_name = 'Software'
            THEN 'Application Login Failure'

        ELSE NULL
    END
WHERE i.ticket_number IN (
    'INC-1001', 'INC-1003', 'INC-1005',
    'INC-1007', 'INC-1013', 'INC-1015',
    'INC-1016', 'INC-1019', 'INC-1023',
    'INC-1029'
);

SELECT COUNT(*) AS total_incident_problems
FROM INCIDENT_PROBLEM;

SELECT
    i.ticket_number,
    i.subject,
    p.problem_title,
    p.root_cause
FROM INCIDENT_PROBLEM ip
JOIN INCIDENT i ON ip.incident_id = i.incident_id
JOIN PROBLEM p ON ip.problem_id = p.problem_id
ORDER BY i.ticket_number;

SELECT 'DEPARTMENT' AS table_name, COUNT(*) AS total FROM DEPARTMENT
UNION ALL SELECT 'ROLE', COUNT(*) FROM ROLE
UNION ALL SELECT 'USER', COUNT(*) FROM USER
UNION ALL SELECT 'SUPPORT_TEAM', COUNT(*) FROM SUPPORT_TEAM
UNION ALL SELECT 'TECHNICIAN', COUNT(*) FROM TECHNICIAN
UNION ALL SELECT 'INCIDENT_CATEGORY', COUNT(*) FROM INCIDENT_CATEGORY
UNION ALL SELECT 'PRIORITY', COUNT(*) FROM PRIORITY
UNION ALL SELECT 'INCIDENT_STATUS', COUNT(*) FROM INCIDENT_STATUS
UNION ALL SELECT 'INCIDENT', COUNT(*) FROM INCIDENT
UNION ALL SELECT 'INCIDENT_HISTORY', COUNT(*) FROM INCIDENT_HISTORY
UNION ALL SELECT 'SLA', COUNT(*) FROM SLA
UNION ALL SELECT 'SLA_TRACKING', COUNT(*) FROM SLA_TRACKING
UNION ALL SELECT 'ASSET', COUNT(*) FROM ASSET
UNION ALL SELECT 'SERVICE', COUNT(*) FROM SERVICE
UNION ALL SELECT 'PROBLEM', COUNT(*) FROM PROBLEM
UNION ALL SELECT 'INCIDENT_ASSET', COUNT(*) FROM INCIDENT_ASSET
UNION ALL SELECT 'INCIDENT_SERVICE', COUNT(*) FROM INCIDENT_SERVICE
UNION ALL SELECT 'INCIDENT_PROBLEM', COUNT(*) FROM INCIDENT_PROBLEM
UNION ALL SELECT 'ESCALATION', COUNT(*) FROM ESCALATION
UNION ALL SELECT 'RESOLUTION', COUNT(*) FROM RESOLUTION
UNION ALL SELECT 'FEEDBACK', COUNT(*) FROM FEEDBACK
UNION ALL SELECT 'AUDIT_LOG', COUNT(*) FROM AUDIT_LOG;

SELECT
    (SELECT COUNT(*) FROM DEPARTMENT) +
    (SELECT COUNT(*) FROM ROLE) +
    (SELECT COUNT(*) FROM USER) +
    (SELECT COUNT(*) FROM SUPPORT_TEAM) +
    (SELECT COUNT(*) FROM TECHNICIAN) +
    (SELECT COUNT(*) FROM INCIDENT_CATEGORY) +
    (SELECT COUNT(*) FROM PRIORITY) +
    (SELECT COUNT(*) FROM INCIDENT_STATUS) +
    (SELECT COUNT(*) FROM INCIDENT) +
    (SELECT COUNT(*) FROM INCIDENT_HISTORY) +
    (SELECT COUNT(*) FROM SLA) +
    (SELECT COUNT(*) FROM SLA_TRACKING) +
    (SELECT COUNT(*) FROM ASSET) +
    (SELECT COUNT(*) FROM SERVICE) +
    (SELECT COUNT(*) FROM PROBLEM) +
    (SELECT COUNT(*) FROM INCIDENT_ASSET) +
    (SELECT COUNT(*) FROM INCIDENT_SERVICE) +
    (SELECT COUNT(*) FROM INCIDENT_PROBLEM) +
    (SELECT COUNT(*) FROM ESCALATION) +
    (SELECT COUNT(*) FROM RESOLUTION) +
    (SELECT COUNT(*) FROM FEEDBACK) +
    (SELECT COUNT(*) FROM AUDIT_LOG)
AS total_project_records;

SELECT
    i.ticket_number,
    i.subject,
    u.name AS employee_name,
    d.department_name,
    p.priority_name,
    s.status_name,
    i.created_at
FROM INCIDENT i
INNER JOIN USER u
    ON i.user_id = u.user_id
INNER JOIN DEPARTMENT d
    ON u.department_id = d.department_id
INNER JOIN PRIORITY p
    ON i.priority_id = p.priority_id
INNER JOIN INCIDENT_STATUS s
    ON i.status_id = s.status_id
ORDER BY i.created_at;

INNER JOIN USER u
ON i.user_id = u.user_id

SELECT
    i.ticket_number,
    i.subject,
    u.name AS employee_name,
    t.technician_id,
    tech_user.name AS technician_name,
    s.status_name
FROM INCIDENT i
INNER JOIN USER u
    ON i.user_id = u.user_id
LEFT JOIN TECHNICIAN t
    ON i.assigned_technician_id = t.technician_id
LEFT JOIN USER tech_user
    ON t.user_id = tech_user.user_id
INNER JOIN INCIDENT_STATUS s
    ON i.status_id = s.status_id
ORDER BY i.incident_id;

SELECT
    ticket_number,
    subject,
    priority_id
FROM INCIDENT
WHERE priority_id > (
    SELECT AVG(priority_id)
    FROM INCIDENT
);

SELECT AVG(priority_id)
FROM INCIDENT;

SELECT
    i.ticket_number,
    i.subject,
    c.category_name,
    p.priority_name
FROM INCIDENT i
JOIN INCIDENT_CATEGORY c
    ON i.category_id = c.category_id
JOIN PRIORITY p
    ON i.priority_id = p.priority_id
WHERE i.priority_id > (
    SELECT AVG(i2.priority_id)
    FROM INCIDENT i2
    WHERE i2.category_id = i.category_id
);

WHERE i2.category_id = i.category_id

SELECT
    d.department_name,
    COUNT(i.incident_id) AS total_incidents
FROM DEPARTMENT d
LEFT JOIN USER u
    ON d.department_id = u.department_id
LEFT JOIN INCIDENT i
    ON u.user_id = i.user_id
GROUP BY
    d.department_id,
    d.department_name
ORDER BY total_incidents DESC;

SELECT
    d.department_name,
    COUNT(i.incident_id) AS total_incidents
FROM DEPARTMENT d
JOIN USER u
    ON d.department_id = u.department_id
JOIN INCIDENT i
    ON u.user_id = i.user_id
GROUP BY
    d.department_id,
    d.department_name
HAVING COUNT(i.incident_id) > 4
ORDER BY total_incidents DESC;

SELECT
    p.priority_name,
    COUNT(i.incident_id) AS total_incidents,
    AVG(i.priority_id) AS average_priority_id,
    MIN(i.created_at) AS first_incident,
    MAX(i.created_at) AS latest_incident
FROM PRIORITY p
LEFT JOIN INCIDENT i
    ON p.priority_id = i.priority_id
GROUP BY
    p.priority_id,
    p.priority_name
ORDER BY p.priority_id;

SELECT
    i.ticket_number,
    i.subject,
    p.priority_name,
    CASE
        WHEN p.priority_name = 'Critical' THEN 'Immediate Attention'
        WHEN p.priority_name = 'High' THEN 'Urgent'
        WHEN p.priority_name = 'Medium' THEN 'Normal'
        WHEN p.priority_name = 'Low' THEN 'Low Attention'
        ELSE 'Unknown'
    END AS urgency_level
FROM INCIDENT i
JOIN PRIORITY p
    ON i.priority_id = p.priority_id
ORDER BY i.incident_id;

SELECT name, email
FROM USER
WHERE role_id = 1

UNION

SELECT u.name, u.email
FROM USER u
JOIN TECHNICIAN t
    ON u.user_id = t.user_id;
    
SELECT name, email
FROM USER
WHERE role_id = 1

UNION ALL

SELECT u.name, u.email
FROM USER u
JOIN TECHNICIAN t
    ON u.user_id = t.user_id;
    
SELECT
    u.name AS technician_name,
    COUNT(i.incident_id) AS total_incidents,
    RANK() OVER (
        ORDER BY COUNT(i.incident_id) DESC
    ) AS workload_rank
FROM TECHNICIAN t
JOIN USER u
    ON t.user_id = u.user_id
LEFT JOIN INCIDENT i
    ON t.technician_id = i.assigned_technician_id
GROUP BY
    t.technician_id,
    u.name;
    
SELECT
    u.name AS technician_name,
    COUNT(i.incident_id) AS total_incidents,

    RANK() OVER (
        ORDER BY COUNT(i.incident_id) DESC
    ) AS rank_position,

    DENSE_RANK() OVER (
        ORDER BY COUNT(i.incident_id) DESC
    ) AS dense_rank_position,

    ROW_NUMBER() OVER (
        ORDER BY COUNT(i.incident_id) DESC, u.name
    ) AS row_position

FROM TECHNICIAN t
JOIN USER u
    ON t.user_id = u.user_id
LEFT JOIN INCIDENT i
    ON t.technician_id = i.assigned_technician_id
GROUP BY
    t.technician_id,
    u.name;
    
WITH TechnicianWorkload AS (
    SELECT
        t.technician_id,
        u.name AS technician_name,
        COUNT(i.incident_id) AS total_incidents
    FROM TECHNICIAN t
    JOIN USER u
        ON t.user_id = u.user_id
    LEFT JOIN INCIDENT i
        ON t.technician_id = i.assigned_technician_id
    GROUP BY
        t.technician_id,
        u.name
)

SELECT *
FROM TechnicianWorkload
WHERE total_incidents > 5;

WITH SLAReport AS (
    SELECT
        i.incident_id,
        i.ticket_number,
        i.subject,
        p.priority_name,
        s.status_name,
        st.resolution_due_at
    FROM INCIDENT i
    JOIN SLA_TRACKING st
        ON i.incident_id = st.incident_id
    JOIN PRIORITY p
        ON i.priority_id = p.priority_id
    JOIN INCIDENT_STATUS s
        ON i.status_id = s.status_id
)

SELECT *
FROM SLAReport
WHERE resolution_due_at < NOW()
AND status_name NOT IN ('Resolved', 'Closed');

CREATE VIEW Open_Incidents AS
SELECT
    i.incident_id,
    i.ticket_number,
    i.subject,
    u.name AS employee_name,
    p.priority_name,
    i.created_at
FROM INCIDENT i
JOIN USER u
    ON i.user_id = u.user_id
JOIN PRIORITY p
    ON i.priority_id = p.priority_id
JOIN INCIDENT_STATUS s
    ON i.status_id = s.status_id
WHERE s.status_name = 'Open';

SELECT * FROM Open_Incidents;

SHOW FULL TABLES
WHERE TABLE_TYPE = 'VIEW';

CREATE VIEW SLA_Monitoring AS
SELECT
    i.ticket_number,
    i.subject,
    p.priority_name,
    s.status_name,
    st.response_due_at,
    st.resolution_due_at,
    st.first_response_at,
    st.resolved_at,
    st.response_breached,
    st.resolution_breached
FROM INCIDENT i
JOIN SLA_TRACKING st
    ON i.incident_id = st.incident_id
JOIN PRIORITY p
    ON i.priority_id = p.priority_id
JOIN INCIDENT_STATUS s
    ON i.status_id = s.status_id;
    
SELECT * FROM SLA_Monitoring;

SELECT *
FROM SLA_Monitoring
WHERE response_breached = TRUE
   OR resolution_breached = TRUE;
   
SHOW INDEX FROM INCIDENT;

CREATE INDEX idx_incident_status
ON INCIDENT(status_id);

CREATE INDEX idx_incident_priority
ON INCIDENT(priority_id);

SHOW INDEX FROM INCIDENT;

EXPLAIN
SELECT *
FROM INCIDENT
WHERE status_id = 1;

EXPLAIN
SELECT *
FROM INCIDENT
WHERE subject = 'Laptop overheating';

WHERE status_id = 1;
WHERE subject = 'Laptop overheating';

DELIMITER //

CREATE PROCEDURE GetIncidentDetails(
    IN ticket_input VARCHAR(20)
)
BEGIN
    SELECT
        i.ticket_number,
        i.subject,
        u.name AS employee_name,
        p.priority_name,
        s.status_name,
        i.created_at
    FROM INCIDENT i
    JOIN USER u ON i.user_id = u.user_id
    JOIN PRIORITY p ON i.priority_id = p.priority_id
    JOIN INCIDENT_STATUS s ON i.status_id = s.status_id
    WHERE i.ticket_number = ticket_input;
END //

DELIMITER ;

CALL GetIncidentDetails('INC-1001');

DELIMITER //

CREATE PROCEDURE GetIncidentsByPriority(
    IN priority_input VARCHAR(20)
)
BEGIN
    SELECT
        i.ticket_number,
        i.subject,
        u.name AS employee_name,
        p.priority_name,
        s.status_name
    FROM INCIDENT i
    JOIN USER u
        ON i.user_id = u.user_id
    JOIN PRIORITY p
        ON i.priority_id = p.priority_id
    JOIN INCIDENT_STATUS s
        ON i.status_id = s.status_id
    WHERE p.priority_name = priority_input
    ORDER BY i.created_at DESC;
END //

DELIMITER ;

CALL GetIncidentsByPriority('Critical');

DELIMITER //

CREATE FUNCTION GetResponseTime(
    priority_input VARCHAR(20)
)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE response_hours INT;

    SELECT response_time_hours
    INTO response_hours
    FROM PRIORITY
    WHERE priority_name = priority_input;

    RETURN response_hours;
END //

DELIMITER ;

SELECT GetResponseTime('Critical') AS response_time_hours;

SELECT GetResponseTime('High') AS response_time_hours;

DELIMITER //

CREATE TRIGGER trg_incident_status_update
AFTER UPDATE ON INCIDENT
FOR EACH ROW
BEGIN
    IF OLD.status_id <> NEW.status_id THEN

        INSERT INTO AUDIT_LOG
        (
            user_id,
            action,
            table_name,
            record_id,
            old_value,
            new_value,
            created_at
        )
        VALUES
        (
            NULL,
            'STATUS_CHANGE',
            'INCIDENT',
            NEW.incident_id,
            CONCAT('Old status ID: ', OLD.status_id),
            CONCAT('New status ID: ', NEW.status_id),
            NOW()
        );

    END IF;
END //

DELIMITER ;

SELECT incident_id, ticket_number, status_id
FROM INCIDENT
WHERE ticket_number = 'INC-1003';

UPDATE INCIDENT
SET status_id = (
    SELECT status_id
    FROM INCIDENT_STATUS
    WHERE status_name = 'Assigned'
)
WHERE ticket_number = 'INC-1003';

SELECT *
FROM AUDIT_LOG
WHERE record_id = (
    SELECT incident_id
    FROM INCIDENT
    WHERE ticket_number = 'INC-1003'
)
AND action = 'STATUS_CHANGE'
ORDER BY log_id DESC;

DELIMITER //

CREATE TRIGGER trg_technician_assignment
AFTER UPDATE ON INCIDENT
FOR EACH ROW
BEGIN
    IF NOT (OLD.assigned_technician_id <=> NEW.assigned_technician_id) THEN

        INSERT INTO INCIDENT_HISTORY
        (
            incident_id,
            changed_by,
            old_status_id,
            new_status_id,
            remarks,
            changed_at,
            old_technician_id,
            new_technician_id
        )
        VALUES
        (
            NEW.incident_id,
            (SELECT user_id FROM USER
             WHERE email = 'karan@company.com'),
            OLD.status_id,
            NEW.status_id,
            'Technician assignment changed.',
            NOW(),
            OLD.assigned_technician_id,
            NEW.assigned_technician_id
        );

    END IF;
END //

DELIMITER ;

UPDATE INCIDENT
SET assigned_technician_id = (
    SELECT technician_id
    FROM TECHNICIAN
    WHERE user_id = (
        SELECT user_id
        FROM USER
        WHERE email = 'aditya@company.com'
    )
)
WHERE ticket_number = 'INC-1003';

SELECT
    i.ticket_number,
    h.remarks,
    old_t.name AS old_technician,
    new_t.name AS new_technician,
    h.changed_at
FROM INCIDENT_HISTORY h
JOIN INCIDENT i
    ON h.incident_id = i.incident_id
LEFT JOIN TECHNICIAN old_tech
    ON h.old_technician_id = old_tech.technician_id
LEFT JOIN USER old_t
    ON old_tech.user_id = old_t.user_id
LEFT JOIN TECHNICIAN new_tech
    ON h.new_technician_id = new_tech.technician_id
LEFT JOIN USER new_t
    ON new_tech.user_id = new_t.user_id
WHERE i.ticket_number = 'INC-1003'
ORDER BY h.history_id DESC;

START TRANSACTION;

UPDATE INCIDENT
SET assigned_technician_id = (
    SELECT technician_id
    FROM TECHNICIAN
    WHERE user_id = (
        SELECT user_id
        FROM USER
        WHERE email = 'aditya@company.com'
    )
)
WHERE ticket_number = 'INC-1006';

UPDATE INCIDENT
SET status_id = (
    SELECT status_id
    FROM INCIDENT_STATUS
    WHERE status_name = 'Assigned'
)
WHERE ticket_number = 'INC-1006';

COMMIT;

SELECT
    i.ticket_number,
    i.subject,
    u.name AS technician_name,
    s.status_name
FROM INCIDENT i
LEFT JOIN TECHNICIAN t
    ON i.assigned_technician_id = t.technician_id
LEFT JOIN USER u
    ON t.user_id = u.user_id
JOIN INCIDENT_STATUS s
    ON i.status_id = s.status_id
WHERE i.ticket_number = 'INC-1006';

START TRANSACTION;

UPDATE INCIDENT
SET priority_id = 4
WHERE ticket_number = 'INC-1006';

SELECT
    i.ticket_number,
    p.priority_name
FROM INCIDENT i
JOIN PRIORITY p
    ON i.priority_id = p.priority_id
WHERE i.ticket_number = 'INC-1006';

ROLLBACK;

SELECT
    i.ticket_number,
    p.priority_name
FROM INCIDENT i
JOIN PRIORITY p
    ON i.priority_id = p.priority_id
WHERE i.ticket_number = 'INC-1006';

START TRANSACTION;

-- Change priority to High
UPDATE INCIDENT
SET priority_id = 3
WHERE ticket_number = 'INC-1012';

-- Create a savepoint
SAVEPOINT after_priority_change;

-- Change status to In Progress
UPDATE INCIDENT
SET status_id = (
    SELECT status_id
    FROM INCIDENT_STATUS
    WHERE status_name = 'In Progress'
)
WHERE ticket_number = 'INC-1012';

-- Undo only the status change
ROLLBACK TO SAVEPOINT after_priority_change;

-- Save the remaining changes
COMMIT;

SELECT
    i.ticket_number,
    p.priority_name,
    s.status_name
FROM INCIDENT i
JOIN PRIORITY p
    ON i.priority_id = p.priority_id
JOIN INCIDENT_STATUS s
    ON i.status_id = s.status_id
WHERE i.ticket_number = 'INC-1012';

CREATE ROLE IF NOT EXISTS 'helpdesk_admin';
CREATE ROLE IF NOT EXISTS 'helpdesk_agent';
CREATE ROLE IF NOT EXISTS 'helpdesk_viewer';

-- Admin: full access to the database
GRANT ALL PRIVILEGES
ON helpdesk_db.*
TO 'helpdesk_admin';

-- Agent: can view, create and update incidents
GRANT SELECT, INSERT, UPDATE
ON helpdesk_db.incident
TO 'helpdesk_agent';

-- Agent: can view and add incident history
GRANT SELECT, INSERT
ON helpdesk_db.incident_history
TO 'helpdesk_agent';

-- Viewer: read-only access to all tables
GRANT SELECT
ON helpdesk_db.*
TO 'helpdesk_viewer';

SHOW GRANTS FOR 'helpdesk_admin';

SHOW GRANTS FOR 'helpdesk_agent';

SHOW GRANTS FOR 'helpdesk_viewer';

REVOKE SELECT
ON helpdesk_db.*
FROM 'helpdesk_viewer';

SHOW GRANTS FOR 'helpdesk_viewer';

GRANT SELECT
ON helpdesk_db.*
TO 'helpdesk_viewer';

SHOW GRANTS FOR 'helpdesk_viewer';

   

    