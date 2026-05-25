USE airport_management;

-- MODEL
INSERT INTO MODEL VALUES
('B737', 'Boeing', '737-800', 189),
('B777', 'Boeing', '777-300', 396),
('A320', 'Airbus', 'A320neo', 194),
('A380', 'Airbus', 'A380-800', 555),
('E190', 'Embraer', 'E190-E2', 114);

-- AIRPLANE
INSERT INTO AIRPLANE VALUES
('TC-001', 'B737', 180, 2015, 'EC-AAA'),
('TC-002', 'B737', 180, 2016, 'EC-BBB'),
('TC-003', 'A320', 190, 2018, 'EC-CCC'),
('TC-004', 'B777', 380, 2019, 'EC-DDD'),
('TC-005', 'A380', 500, 2020, 'EC-EEE'),
('TC-006', 'E190', 110, 2017, 'EC-FFF'),
('TC-007', 'A320', 185, 2021, 'EC-GGG');

-- HANGAR
INSERT INTO HANGAR VALUES
('H1', 'North Terminal', 5),
('H2', 'South Terminal', 3),
('H3', 'Maintenance Area', 4),
('H4', 'East Wing', 6);

-- HANGAR_ASSIGNMENT
INSERT INTO HANGAR_ASSIGNMENT (plane_no, hangar_no, in_datetime, out_datetime) VALUES
('TC-001', 'H1', '2024-01-10 08:00:00', '2024-01-15 10:00:00'),
('TC-002', 'H1', '2024-02-01 09:00:00', '2024-02-05 11:00:00'),
('TC-003', 'H2', '2024-03-01 07:00:00', NULL),
('TC-004', 'H3', '2024-03-10 06:00:00', NULL),
('TC-005', 'H4', '2024-04-01 08:00:00', '2024-04-20 09:00:00'),
('TC-006', 'H2', '2024-04-10 10:00:00', NULL),
('TC-007', 'H1', '2024-05-01 08:00:00', NULL);

-- EMPLOYEE
INSERT INTO EMPLOYEE VALUES
('SSN001', 'Ahmet', 'Yılmaz', '2010-06-01', 55000, 'U001'),
('SSN002', 'Mehmet', 'Kaya', '2012-03-15', 52000, 'U002'),
('SSN003', 'Ayşe', 'Demir', '2015-09-20', 48000, 'U003'),
('SSN004', 'Fatma', 'Çelik', '2018-01-10', 47000, 'U004'),
('SSN005', 'Ali', 'Şahin', '2011-07-22', 60000, 'U005'),
('SSN006', 'Zeynep', 'Arslan', '2016-04-05', 53000, 'U006'),
('SSN007', 'Hasan', 'Kurt', '2013-11-30', 51000, 'U007'),
('SSN008', 'Elif', 'Öztürk', '2019-08-14', 46000, 'U008'),
('SSN009', 'Murat', 'Aydın', '2014-02-28', 58000, 'U009'),
('SSN010', 'Selin', 'Bozkurt', '2020-05-17', 44000, 'U010');

-- TECHNICIAN
INSERT INTO TECHNICIAN VALUES
('SSN001'),
('SSN002'),
('SSN003'),
('SSN004'),
('SSN005');

-- TECHNICIAN_EXPERTISE
INSERT INTO TECHNICIAN_EXPERTISE VALUES
('SSN001', 'B737'),
('SSN001', 'B777'),
('SSN002', 'A320'),
('SSN002', 'A380'),
('SSN003', 'B737'),
('SSN003', 'E190'),
('SSN004', 'A320'),
('SSN005', 'B777'),
('SSN005', 'A380'),
('SSN005', 'E190');

-- TRAFFIC_CONTROLLER
INSERT INTO TRAFFIC_CONTROLLER VALUES
('SSN006', '2024-03-15'),
('SSN007', '2024-01-20'),
('SSN008', '2023-11-10'),
('SSN009', '2024-04-05'),
('SSN010', '2024-02-28');

-- TEST
INSERT INTO TEST VALUES
(1, 'Engine Check', 'Full engine performance test', 100),
(2, 'Landing Gear Test', 'Hydraulic and mechanical landing gear inspection', 100),
(3, 'Avionics Test', 'Navigation and communication systems check', 100),
(4, 'Fuel System Test', 'Fuel leak and pressure test', 100),
(5, 'Structural Inspection', 'Visual and stress test on airframe', 100);

-- TEST_EVENT
INSERT INTO TEST_EVENT (plane_no, ssn, test_id, test_date, hours_spent, score) VALUES
('TC-001', 'SSN001', 1, '2024-01-12', 3.5, 88),
('TC-001', 'SSN001', 2, '2024-01-13', 2.0, 92),
('TC-002', 'SSN003', 1, '2024-02-03', 4.0, 75),
('TC-003', 'SSN002', 3, '2024-03-05', 2.5, 95),
('TC-004', 'SSN005', 4, '2024-03-12', 3.0, 80),
('TC-005', 'SSN005', 5, '2024-04-15', 5.0, 70),
('TC-006', 'SSN003', 2, '2024-04-12', 2.0, 85),
('TC-007', 'SSN004', 3, '2024-05-03', 1.5, 98),
('TC-001', 'SSN002', 4, '2024-05-10', 3.0, 90),
('TC-004', 'SSN001', 5, '2024-05-15', 4.5, 78);

-- REPAIR
INSERT INTO REPAIR (plane_no, ssn, repair_date, repair_type, description, cost) VALUES
('TC-001', 'SSN001', '2024-01-14', 'Engine', 'Replaced fuel injector', 12000),
('TC-002', 'SSN002', '2024-02-04', 'Landing Gear', 'Hydraulic seal replacement', 8500),
('TC-003', 'SSN003', '2024-03-08', 'Avionics', 'GPS module update', 3200),
('TC-005', 'SSN005', '2024-04-18', 'Structural', 'Wing panel repair', 25000),
('TC-006', 'SSN004', '2024-04-13', 'Engine', 'Oil leak fix', 6700),
('TC-007', 'SSN002', '2024-05-05', 'Fuel System', 'Fuel pump replacement', 9400);

-- GATE
INSERT INTO GATE VALUES
('G1', 'A', 'active'),
('G2', 'A', 'active'),
('G3', 'B', 'active'),
('G4', 'B', 'maintenance'),
('G5', 'C', 'active'),
('G6', 'C', 'closed');

-- FLIGHT
INSERT INTO FLIGHT VALUES
('TK101', 'TC-001', 'G1', 'Istanbul', '2024-05-01 06:00:00', '2024-05-01 07:30:00', 'landed'),
('TK102', 'TC-002', 'G2', 'Ankara', '2024-05-01 09:00:00', '2024-05-01 10:15:00', 'landed'),
('TK103', 'TC-003', 'G3', 'Izmir', '2024-05-02 11:00:00', '2024-05-02 12:30:00', 'landed'),
('TK104', 'TC-004', 'G1', 'London', '2024-05-03 14:00:00', '2024-05-03 17:00:00', 'landed'),
('TK105', 'TC-005', 'G5', 'Dubai', '2024-05-04 22:00:00', '2024-05-05 03:00:00', 'landed'),
('TK106', 'TC-006', 'G2', 'Antalya', '2024-05-05 08:00:00', '2024-05-05 09:00:00', 'departed'),
('TK107', 'TC-007', 'G3', 'Frankfurt', '2024-05-06 15:00:00', '2024-05-06 18:30:00', 'scheduled'),
('TK108', 'TC-001', 'G5', 'Berlin', '2024-05-07 07:00:00', '2024-05-07 10:00:00', 'scheduled');
