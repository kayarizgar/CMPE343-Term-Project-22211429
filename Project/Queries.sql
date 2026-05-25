USE airport_management;

-- Q1: List all airplanes with their model information
SELECT a.plane_no, a.registration_code, m.model_name, m.manufacturer, a.capacity
FROM AIRPLANE a
JOIN MODEL m ON a.model_no = m.model_no;

-- Q2: Show which hangar each airplane is currently parked in
SELECT a.plane_no, a.registration_code, h.hangar_no, h.location, ha.in_datetime
FROM HANGAR_ASSIGNMENT ha
JOIN AIRPLANE a ON ha.plane_no = a.plane_no
JOIN HANGAR h ON ha.hangar_no = h.hangar_no
WHERE ha.out_datetime IS NULL;

-- Q3: Total number of test events per airplane
SELECT a.plane_no, a.registration_code, COUNT(te.event_id) AS total_tests
FROM AIRPLANE a
LEFT JOIN TEST_EVENT te ON a.plane_no = te.plane_no
GROUP BY a.plane_no, a.registration_code
ORDER BY total_tests DESC;

-- Q4: Average test score per technician
SELECT e.first_name, e.last_name, ROUND(AVG(te.score), 2) AS avg_score
FROM TEST_EVENT te
JOIN EMPLOYEE e ON te.ssn = e.ssn
GROUP BY te.ssn, e.first_name, e.last_name
ORDER BY avg_score DESC;

-- Q5: List technicians and the plane models they are expert in
SELECT e.first_name, e.last_name, m.model_name, m.manufacturer
FROM TECHNICIAN_EXPERTISE tex
JOIN EMPLOYEE e ON tex.ssn = e.ssn
JOIN MODEL m ON tex.model_no = m.model_no
ORDER BY e.last_name;

-- Q6: Total repair cost per airplane
SELECT a.plane_no, a.registration_code, SUM(r.cost) AS total_repair_cost
FROM AIRPLANE a
JOIN REPAIR r ON a.plane_no = r.plane_no
GROUP BY a.plane_no, a.registration_code
ORDER BY total_repair_cost DESC;

-- Q7: Traffic controllers whose medical exam is older than 1 year
SELECT e.first_name, e.last_name, tc.last_exam_date,
       DATEDIFF(CURDATE(), tc.last_exam_date) AS days_since_exam
FROM TRAFFIC_CONTROLLER tc
JOIN EMPLOYEE e ON tc.ssn = e.ssn
WHERE tc.last_exam_date < DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- Q8: Number of flights per destination
SELECT destination, COUNT(*) AS total_flights
FROM FLIGHT
GROUP BY destination
ORDER BY total_flights DESC;

-- Q9: Airplanes that have never been tested
SELECT a.plane_no, a.registration_code
FROM AIRPLANE a
WHERE a.plane_no NOT IN (SELECT DISTINCT plane_no FROM TEST_EVENT);

-- Q10: Monthly test activity (how many tests were done each month)
SELECT DATE_FORMAT(test_date, '%Y-%m') AS month, COUNT(*) AS total_tests
FROM TEST_EVENT
GROUP BY month
ORDER BY month;

-- Q11: Technician who spent the most hours on tests
SELECT e.first_name, e.last_name, SUM(te.hours_spent) AS total_hours
FROM TEST_EVENT te
JOIN EMPLOYEE e ON te.ssn = e.ssn
GROUP BY te.ssn, e.first_name, e.last_name
ORDER BY total_hours DESC
LIMIT 1;

-- Q12: List all employees with their role (Technician / Traffic Controller / Other)
SELECT e.ssn, e.first_name, e.last_name,
    CASE
        WHEN t.ssn IS NOT NULL THEN 'Technician'
        WHEN tc.ssn IS NOT NULL THEN 'Traffic Controller'
        ELSE 'Other'
    END AS role
FROM EMPLOYEE e
LEFT JOIN TECHNICIAN t ON e.ssn = t.ssn
LEFT JOIN TRAFFIC_CONTROLLER tc ON e.ssn = tc.ssn;

-- Q13: Average repair cost by repair type
SELECT repair_type, ROUND(AVG(cost), 2) AS avg_cost, COUNT(*) AS total_repairs
FROM REPAIR
GROUP BY repair_type
ORDER BY avg_cost DESC;

-- Q14: Airplanes with test score below 80 in any test
SELECT DISTINCT a.plane_no, a.registration_code, te.score, t.test_name
FROM TEST_EVENT te
JOIN AIRPLANE a ON te.plane_no = a.plane_no
JOIN TEST t ON te.test_id = t.test_id
WHERE te.score < 80
ORDER BY te.score;

-- Q15: Total flights and average flight duration per airplane
SELECT a.plane_no, a.registration_code,
       COUNT(f.flight_no) AS total_flights,
       ROUND(AVG(TIMESTAMPDIFF(MINUTE, f.departure_time, f.arrival_time)), 0) AS avg_duration_minutes
FROM AIRPLANE a
JOIN FLIGHT f ON a.plane_no = f.plane_no
GROUP BY a.plane_no, a.registration_code
ORDER BY total_flights DESC;
