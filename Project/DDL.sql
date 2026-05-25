CREATE DATABASE IF NOT EXISTS airport_management;
USE airport_management;

CREATE TABLE MODEL (
    model_no VARCHAR(20) PRIMARY KEY,
    manufacturer VARCHAR(100),
    model_name VARCHAR(100),
    max_capacity INT
);

CREATE TABLE AIRPLANE (
    plane_no VARCHAR(20) PRIMARY KEY,
    model_no VARCHAR(20),
    capacity INT,
    manufacture_year YEAR,
    registration_code VARCHAR(20) UNIQUE,
    FOREIGN KEY (model_no) REFERENCES MODEL(model_no)
);

CREATE TABLE HANGAR (
    hangar_no VARCHAR(10) PRIMARY KEY,
    location VARCHAR(100),
    capacity INT
);

CREATE TABLE HANGAR_ASSIGNMENT (
    assignment_id INT PRIMARY KEY AUTO_INCREMENT,
    plane_no VARCHAR(20),
    hangar_no VARCHAR(10),
    in_datetime DATETIME,
    out_datetime DATETIME,
    FOREIGN KEY (plane_no) REFERENCES AIRPLANE(plane_no),
    FOREIGN KEY (hangar_no) REFERENCES HANGAR(hangar_no)
);

CREATE TABLE EMPLOYEE (
    ssn VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hire_date DATE,
    salary DECIMAL(10,2),
    union_membership_no VARCHAR(20) UNIQUE
);

CREATE TABLE TECHNICIAN (
    ssn VARCHAR(20) PRIMARY KEY,
    FOREIGN KEY (ssn) REFERENCES EMPLOYEE(ssn)
);

CREATE TABLE TECHNICIAN_EXPERTISE (
    ssn VARCHAR(20),
    model_no VARCHAR(20),
    PRIMARY KEY (ssn, model_no),
    FOREIGN KEY (ssn) REFERENCES TECHNICIAN(ssn),
    FOREIGN KEY (model_no) REFERENCES MODEL(model_no)
);

CREATE TABLE TRAFFIC_CONTROLLER (
    ssn VARCHAR(20) PRIMARY KEY,
    last_exam_date DATE,
    FOREIGN KEY (ssn) REFERENCES EMPLOYEE(ssn)
);

CREATE TABLE TEST (
    test_id INT PRIMARY KEY AUTO_INCREMENT,
    test_name VARCHAR(100),
    description TEXT,
    max_score DECIMAL(5,2)
);

CREATE TABLE TEST_EVENT (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    plane_no VARCHAR(20),
    ssn VARCHAR(20),
    test_id INT,
    test_date DATE,
    hours_spent DECIMAL(4,1),
    score DECIMAL(5,2),
    FOREIGN KEY (plane_no) REFERENCES AIRPLANE(plane_no),
    FOREIGN KEY (ssn) REFERENCES TECHNICIAN(ssn),
    FOREIGN KEY (test_id) REFERENCES TEST(test_id)
);

CREATE TABLE REPAIR (
    repair_id INT PRIMARY KEY AUTO_INCREMENT,
    plane_no VARCHAR(20),
    ssn VARCHAR(20),
    repair_date DATE,
    repair_type VARCHAR(100),
    description TEXT,
    cost DECIMAL(10,2),
    FOREIGN KEY (plane_no) REFERENCES AIRPLANE(plane_no),
    FOREIGN KEY (ssn) REFERENCES TECHNICIAN(ssn)
);

CREATE TABLE GATE (
    gate_no VARCHAR(10) PRIMARY KEY,
    terminal VARCHAR(10),
    status VARCHAR(20)
);

CREATE TABLE FLIGHT (
    flight_no VARCHAR(20) PRIMARY KEY,
    plane_no VARCHAR(20),
    gate_no VARCHAR(10),
    destination VARCHAR(100),
    departure_time DATETIME,
    arrival_time DATETIME,
    status VARCHAR(20),
    FOREIGN KEY (plane_no) REFERENCES AIRPLANE(plane_no),
    FOREIGN KEY (gate_no) REFERENCES GATE(gate_no)
);
