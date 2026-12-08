CREATE TABLE hr_ops_tickets (
    ticket_id INT PRIMARY KEY,
    region VARCHAR(50),
    category VARCHAR(50),
    priority VARCHAR(20),
    resolution_hours DECIMAL(5, 1),
    status VARCHAR(20),
    assigned_to VARCHAR(50)
);

INSERT INTO hr_ops_tickets (ticket_id, region, category, priority, resolution_hours, status, assigned_to)
VALUES
    (101, 'USA', 'Pre-Payroll', 'High', 4.5, 'Closed', 'Priya'),
    (102, 'UK', 'Onboarding', 'Low', 18.0, 'Closed', 'Rahul'),
    (103, 'Czech', 'Pre-Payroll', 'High', 12.0, 'Open', NULL),
    (104, 'USA', 'Exit Formalities', 'Medium', 26.5, 'Closed', 'Priya'),
    (105, 'Poland', 'Pre-Payroll', 'Medium', 8.0, 'Closed', 'Ananya'),
    (106, 'Czech', 'Time & Attendance', 'High', 6.0, 'Closed', 'Rahul'),
    (107, 'UK', 'Exit Formalities', 'High', 30.0, 'Open', 'Ananya'),
    (108, 'Mexico', 'Onboarding', 'Low', 15.0, 'Closed', NULL);
