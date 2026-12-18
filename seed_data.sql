
USE SaaS_Management_DB;

-- 1. Tenants
INSERT INTO Tenants
(company_name, email) VALUES
('ABC Technologies', 'abc@gmail.com'),
('XYZ Solutions', 'xyz@gmail.com');

-- 2. Users
INSERT INTO Users
(tenant_id, user_name, email, role) VALUES
(1, 'Dinesh', 'dinesh@gmail.com', 'Admin'),
(1, 'Arun', 'arun@gmail.com', 'Developer'),
(2, 'Kumar', 'kumar@gmail.com', 'Manager');

-- 3. User Profiles
INSERT INTO User_Profiles
(user_id, phone, city) VALUES
(1, '9876543210', 'Chennai'),
(2, '9876543211', 'Madurai'),
(3, '9876543212', 'Coimbatore');

-- 4. Projects
INSERT INTO Projects
(tenant_id, project_name, status) VALUES
(1, 'Campus Management', 'Active'),
(1, 'IoT Monitoring', 'Completed'),
(2, 'Smart Billing', 'On Hold');

-- 5. Project Members
INSERT INTO Project_Members
(project_id, user_id) VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 3);

-- 6. Tasks
INSERT INTO Tasks
(project_id, task_name, priority) VALUES
(1, 'Database Design', 'High'),
(1, 'Frontend Development', 'Medium'),
(2, 'Sensor Integration', 'High'),
(3, 'Billing Module', 'Low');
