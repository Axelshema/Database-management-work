mysql> show tables;
+------------------------+
| Tables_in_employe_work |
+------------------------+
| departments            |
| employee_projects      |
| employees              |
| projects               |
+------------------------+
4 rows in set (0.00 sec)

mysql> select * from departments
    -> ;
+---------------+--------------------------+
| department_id | department_name          |
+---------------+--------------------------+
|             1 | Human Resources          |
|             2 | Finance                  |
|             3 | Information Technology   |
|             4 | Marketing                |
|             5 | Legal                    |
|             6 | Operations               |
|             7 | Customer Service         |
|             8 | Sales                    |
|             9 | Research and Development |
|            10 | Procurement              |
+---------------+--------------------------+
10 rows in set (0.00 sec)

mysql> select * from employee_projects;
+-------------+------------+---------------+
| employee_id | project_id | assigned_date |
+-------------+------------+---------------+
|         101 |        201 | 2023-01-10    |
|         102 |        203 | 2024-01-05    |
|         103 |        202 | 2022-05-20    |
|         104 |        204 | 2025-02-10    |
|         105 |        203 | 2024-01-07    |
|         106 |        207 | 2022-04-15    |
|         107 |        205 | 2023-07-15    |
|         108 |        210 | 2022-09-10    |
|         109 |        208 | 2025-01-10    |
|         110 |        206 | 2021-11-05    |
+-------------+------------+---------------+
10 rows in set (0.00 sec)

mysql> select * from employees;
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
| employee_id | first_name | last_name | email                     | hire_date  | salary  | department_id |
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
|         101 | Alice      | Johnson   | alice.johnson@company.com | 2015-03-15 | 4500.00 |             1 |
|         102 | Bob        | Smith     | bob.smith@company.com     | 2018-06-23 | 5200.00 |             3 |
|         103 | Carol      | Adams     | carol.adams@company.com   | 2012-09-10 | 6700.00 |             2 |
|         104 | David      | Lee       | david.lee@company.com     | 2020-01-05 | 3800.00 |             4 |
|         105 | Eve        | Martins   | eve.martins@company.com   | 2019-12-11 | 4000.00 |             3 |
|         106 | Frank      | Green     | frank.green@company.com   | 2017-07-08 | 6000.00 |             8 |
|         107 | Grace      | Brown     | grace.brown@company.com   | 2014-11-02 | 4900.00 |             5 |
|         108 | Hank       | Wilson    | hank.wilson@company.com   | 2013-02-17 | 3100.00 |             6 |
|         109 | Ivy        | Clark     | ivy.clark@company.com     | 2021-08-30 | 2700.00 |             9 |
|         110 | Jake       | White     | jake.white@company.com    | 2022-05-19 | 3600.00 |             7 |
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
10 rows in set (0.00 sec)

mysql> select * from projects;
+------------+---------------------------+------------+------------+
| project_id | project_name              | start_date | end_date   |
+------------+---------------------------+------------+------------+
|        201 | HR Revamp                 | 2023-01-01 | 2023-12-31 |
|        202 | Finance Automation        | 2022-05-15 | 2023-04-30 |
|        203 | IT Infrastructure Upgrade | 2024-01-01 | NULL       |
|        204 | Marketing Blitz 2025      | 2025-02-01 | 2025-06-30 |
|        205 | Legal Compliance          | 2023-07-10 | 2024-01-10 |
|        206 | Customer Portal           | 2021-11-01 | 2022-10-31 |
|        207 | Sales Booster             | 2022-04-01 | 2023-03-31 |
|        208 | R&D Pilot                 | 2025-01-01 | NULL       |
|        209 | Procurement Tracker       | 2024-03-15 | 2024-11-15 |
|        210 | Operations Streamline     | 2022-09-01 | 2023-09-01 |
+------------+---------------------------+------------+------------+
10 rows in set (0.00 sec)

mysql> SELECT CONCAT(first_name, ' ', last_name) FROM employees;
+------------------------------------+
| CONCAT(first_name, ' ', last_name) |
+------------------------------------+
| Alice Johnson                      |
| Bob Smith                          |
| Carol Adams                        |
| David Lee                          |
| Eve Martins                        |
| Frank Green                        |
| Grace Brown                        |
| Hank Wilson                        |
| Ivy Clark                          |
| Jake White                         |
+------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT LOWER(first_name), LOWER(last_name) FROM employees;
+-------------------+------------------+
| LOWER(first_name) | LOWER(last_name) |
+-------------------+------------------+
| alice             | johnson          |
| bob               | smith            |
| carol             | adams            |
| david             | lee              |
| eve               | martins          |
| frank             | green            |
| grace             | brown            |
| hank              | wilson           |
| ivy               | clark            |
| jake              | white            |
+-------------------+------------------+
10 rows in set (0.00 sec)

mysql> SELECT SUBSTRING(first_name, 1, 3) FROM employees;
+-----------------------------+
| SUBSTRING(first_name, 1, 3) |
+-----------------------------+
| Ali                         |
| Bob                         |
| Car                         |
| Dav                         |
| Eve                         |
| Fra                         |
| Gra                         |
| Han                         |
| Ivy                         |
| Jak                         |
+-----------------------------+
10 rows in set (0.00 sec)

mysql> SELECT REPLACE(email, '@company.com', '@org.com') FROM employees;
+--------------------------------------------+
| REPLACE(email, '@company.com', '@org.com') |
+--------------------------------------------+
| alice.johnson@org.com                      |
| bob.smith@org.com                          |
| carol.adams@org.com                        |
| david.lee@org.com                          |
| eve.martins@org.com                        |
| frank.green@org.com                        |
| grace.brown@org.com                        |
| hank.wilson@org.com                        |
| ivy.clark@org.com                          |
| jake.white@org.com                         |
+--------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT TRIM(' padded string ');
+-------------------------+
| TRIM(' padded string ') |
+-------------------------+
| padded string           |
+-------------------------+
1 row in set (0.00 sec)

mysql> SELECT CHAR_LENGTH(CONCAT(first_name, ' ', last_name)) FROM employees;
+-------------------------------------------------+
| CHAR_LENGTH(CONCAT(first_name, ' ', last_name)) |
+-------------------------------------------------+
|                                              13 |
|                                               9 |
|                                              11 |
|                                               9 |
|                                              11 |
|                                              11 |
|                                              11 |
|                                              11 |
|                                               9 |
|                                              10 |
+-------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT INSTR(email, '@') FROM employees;
+-------------------+
| INSTR(email, '@') |
+-------------------+
|                14 |
|                10 |
|                12 |
|                10 |
|                12 |
|                12 |
|                12 |
|                12 |
|                10 |
|                11 |
+-------------------+
10 rows in set (0.00 sec)

mysql> SELECT CONCAT('Mr./Ms. ', first_name, ' ', last_name) FROM employees;
+------------------------------------------------+
| CONCAT('Mr./Ms. ', first_name, ' ', last_name) |
+------------------------------------------------+
| Mr./Ms. Alice Johnson                          |
| Mr./Ms. Bob Smith                              |
| Mr./Ms. Carol Adams                            |
| Mr./Ms. David Lee                              |
| Mr./Ms. Eve Martins                            |
| Mr./Ms. Frank Green                            |
| Mr./Ms. Grace Brown                            |
| Mr./Ms. Hank Wilson                            |
| Mr./Ms. Ivy Clark                              |
| Mr./Ms. Jake White                             |
+------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT UPPER(project_name) FROM projects;
+---------------------------+
| UPPER(project_name)       |
+---------------------------+
| HR REVAMP                 |
| FINANCE AUTOMATION        |
| IT INFRASTRUCTURE UPGRADE |
| MARKETING BLITZ 2025      |
| LEGAL COMPLIANCE          |
| CUSTOMER PORTAL           |
| SALES BOOSTER             |
| R&D PILOT                 |
| PROCUREMENT TRACKER       |
| OPERATIONS STREAMLINE     |
+---------------------------+
10 rows in set (0.00 sec)

mysql> SELECT REPLACE(project_name, '-', '') FROM projects;
+--------------------------------+
| REPLACE(project_name, '-', '') |
+--------------------------------+
| HR Revamp                      |
| Finance Automation             |
| IT Infrastructure Upgrade      |
| Marketing Blitz 2025           |
| Legal Compliance               |
| Customer Portal                |
| Sales Booster                  |
| R&D Pilot                      |
| Procurement Tracker            |
| Operations Streamline          |
+--------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT CONCAT('Emp: ', e.first_name, ' ', e.last_name, ' (', d.department_name, ')') FROM employees e
    -> JOIN departments d ON e.department_id = d.department_id;
+-------------------------------------------------------------------------------+
| CONCAT('Emp: ', e.first_name, ' ', e.last_name, ' (', d.department_name, ')') |
+-------------------------------------------------------------------------------+
| Emp: Alice Johnson (Human Resources)                                          |
| Emp: Bob Smith (Information Technology)                                       |
| Emp: Carol Adams (Finance)                                                    |
| Emp: David Lee (Marketing)                                                    |
| Emp: Eve Martins (Information Technology)                                     |
| Emp: Frank Green (Sales)                                                      |
| Emp: Grace Brown (Legal)                                                      |
| Emp: Hank Wilson (Operations)                                                 |
| Emp: Ivy Clark (Research and Development)                                     |
| Emp: Jake White (Customer Service)                                            |
+-------------------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT email, CHAR_LENGTH(email) FROM employees;
+---------------------------+--------------------+
| email                     | CHAR_LENGTH(email) |
+---------------------------+--------------------+
| alice.johnson@company.com |                 25 |
| bob.smith@company.com     |                 21 |
| carol.adams@company.com   |                 23 |
| david.lee@company.com     |                 21 |
| eve.martins@company.com   |                 23 |
| frank.green@company.com   |                 23 |
| grace.brown@company.com   |                 23 |
| hank.wilson@company.com   |                 23 |
| ivy.clark@company.com     |                 21 |
| jake.white@company.com    |                 22 |
+---------------------------+--------------------+
10 rows in set (0.00 sec)

mysql> SELECT SUBSTRING_INDEX(email, '@', 1) FROM employees;
+--------------------------------+
| SUBSTRING_INDEX(email, '@', 1) |
+--------------------------------+
| alice.johnson                  |
| bob.smith                      |
| carol.adams                    |
| david.lee                      |
| eve.martins                    |
| frank.green                    |
| grace.brown                    |
| hank.wilson                    |
| ivy.clark                      |
| jake.white                     |
+--------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT CONCAT(UPPER(last_name), ', ', first_name) FROM employees;
+--------------------------------------------+
| CONCAT(UPPER(last_name), ', ', first_name) |
+--------------------------------------------+
| JOHNSON, Alice                             |
| SMITH, Bob                                 |
| ADAMS, Carol                               |
| LEE, David                                 |
| MARTINS, Eve                               |
| GREEN, Frank                               |
| BROWN, Grace                               |
| WILSON, Hank                               |
| CLARK, Ivy                                 |
| WHITE, Jake                                |
+--------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT
    ->   CONCAT(first_name, ' ', last_name,
    ->     CASE WHEN p.end_date IS NULL OR p.end_date >= CURDATE() THEN ' (Active)'
    ->     ELSE '' END
    ->   )
    -> FROM employees e
    -> LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id
    -> LEFT JOIN projects p ON ep.project_id = p.project_id;
+-------------------------------------------------------------------------------------------------------------------------------------+
| CONCAT(first_name, ' ', last_name,
    CASE WHEN p.end_date IS NULL OR p.end_date >= CURDATE() THEN ' (Active)'
    ELSE '' END
  ) |
+-------------------------------------------------------------------------------------------------------------------------------------+
| Alice Johnson                                                                                                                       |
| Bob Smith (Active)                                                                                                                  |
| Carol Adams                                                                                                                         |
| David Lee                                                                                                                           |
| Eve Martins (Active)                                                                                                                |
| Frank Green                                                                                                                         |
| Grace Brown                                                                                                                         |
| Hank Wilson                                                                                                                         |
| Ivy Clark (Active)                                                                                                                  |
| Jake White                                                                                                                          |
+-------------------------------------------------------------------------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT first_name, salary, ROUND(salary) FROM employees;
+------------+---------+---------------+
| first_name | salary  | ROUND(salary) |
+------------+---------+---------------+
| Alice      | 4500.00 |          4500 |
| Bob        | 5200.00 |          5200 |
| Carol      | 6700.00 |          6700 |
| David      | 3800.00 |          3800 |
| Eve        | 4000.00 |          4000 |
| Frank      | 6000.00 |          6000 |
| Grace      | 4900.00 |          4900 |
| Hank       | 3100.00 |          3100 |
| Ivy        | 2700.00 |          2700 |
| Jake       | 3600.00 |          3600 |
+------------+---------+---------------+
10 rows in set (0.00 sec)

mysql> SELECT * FROM employees WHERE MOD(ROUND(salary), 2) = 0;
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
| employee_id | first_name | last_name | email                     | hire_date  | salary  | department_id |
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
|         101 | Alice      | Johnson   | alice.johnson@company.com | 2015-03-15 | 4500.00 |             1 |
|         102 | Bob        | Smith     | bob.smith@company.com     | 2018-06-23 | 5200.00 |             3 |
|         103 | Carol      | Adams     | carol.adams@company.com   | 2012-09-10 | 6700.00 |             2 |
|         104 | David      | Lee       | david.lee@company.com     | 2020-01-05 | 3800.00 |             4 |
|         105 | Eve        | Martins   | eve.martins@company.com   | 2019-12-11 | 4000.00 |             3 |
|         106 | Frank      | Green     | frank.green@company.com   | 2017-07-08 | 6000.00 |             8 |
|         107 | Grace      | Brown     | grace.brown@company.com   | 2014-11-02 | 4900.00 |             5 |
|         108 | Hank       | Wilson    | hank.wilson@company.com   | 2013-02-17 | 3100.00 |             6 |
|         109 | Ivy        | Clark     | ivy.clark@company.com     | 2021-08-30 | 2700.00 |             9 |
|         110 | Jake       | White     | jake.white@company.com    | 2022-05-19 | 3600.00 |             7 |
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
10 rows in set (0.00 sec)

mysql> SELECT project_name, DATEDIFF(end_date, start_date) FROM projects;
+---------------------------+--------------------------------+
| project_name              | DATEDIFF(end_date, start_date) |
+---------------------------+--------------------------------+
| HR Revamp                 |                            364 |
| Finance Automation        |                            350 |
| IT Infrastructure Upgrade |                           NULL |
| Marketing Blitz 2025      |                            149 |
| Legal Compliance          |                            184 |
| Customer Portal           |                            364 |
| Sales Booster             |                            364 |
| R&D Pilot                 |                           NULL |
| Procurement Tracker       |                            245 |
| Operations Streamline     |                            365 |
+---------------------------+--------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT ABS((SELECT salary FROM employees WHERE employee_id = 101) - (SELECT salary FROM employees WHERE employee_id = 102)) FROM employees;
+----------------------------------------------------------------------------------------------------------------------+
| ABS((SELECT salary FROM employees WHERE employee_id = 101) - (SELECT salary FROM employees WHERE employee_id = 102)) |
+----------------------------------------------------------------------------------------------------------------------+
|                                                                                                               700.00 |
|                                                                                                               700.00 |
|                                                                                                               700.00 |
|                                                                                                               700.00 |
|                                                                                                               700.00 |
|                                                                                                               700.00 |
|                                                                                                               700.00 |
|                                                                                                               700.00 |
|                                                                                                               700.00 |
|                                                                                                               700.00 |
+----------------------------------------------------------------------------------------------------------------------+
10 rows in set (0.01 sec)

mysql> SELECT first_name, salary, salary * POWER(1.1, 1) FROM employees;
+------------+---------+------------------------+
| first_name | salary  | salary * POWER(1.1, 1) |
+------------+---------+------------------------+
| Alice      | 4500.00 |                   4950 |
| Bob        | 5200.00 |      5720.000000000001 |
| Carol      | 6700.00 |      7370.000000000001 |
| David      | 3800.00 |                   4180 |
| Eve        | 4000.00 |                   4400 |
| Frank      | 6000.00 |      6600.000000000001 |
| Grace      | 4900.00 |                   5390 |
| Hank       | 3100.00 |     3410.0000000000005 |
| Ivy        | 2700.00 |     2970.0000000000005 |
| Jake       | 3600.00 |     3960.0000000000005 |
+------------+---------+------------------------+
10 rows in set (0.00 sec)

mysql> SELECT employee_id, FLOOR(1000 + RAND() * 9000) FROM employees;
+-------------+-----------------------------+
| employee_id | FLOOR(1000 + RAND() * 9000) |
+-------------+-----------------------------+
|         101 |                        3447 |
|         102 |                        6842 |
|         103 |                        4869 |
|         104 |                        2820 |
|         105 |                        7491 |
|         106 |                        9999 |
|         107 |                        8519 |
|         108 |                        2600 |
|         109 |                        4445 |
|         110 |                        4425 |
+-------------+-----------------------------+
10 rows in set (0.00 sec)

mysql> SELECT salary, CEIL(salary), FLOOR(salary) FROM employees;
+---------+--------------+---------------+
| salary  | CEIL(salary) | FLOOR(salary) |
+---------+--------------+---------------+
| 4500.00 |         4500 |          4500 |
| 5200.00 |         5200 |          5200 |
| 6700.00 |         6700 |          6700 |
| 3800.00 |         3800 |          3800 |
| 4000.00 |         4000 |          4000 |
| 6000.00 |         6000 |          6000 |
| 4900.00 |         4900 |          4900 |
| 3100.00 |         3100 |          3100 |
| 2700.00 |         2700 |          2700 |
| 3600.00 |         3600 |          3600 |
+---------+--------------+---------------+
10 rows in set (0.00 sec)

mysql> SELECT LENGTH('0788123456');
+----------------------+
| LENGTH('0788123456') |
+----------------------+
|                   10 |
+----------------------+
1 row in set (0.00 sec)

mysql> SELECT salary, CHAR_LENGTH(TRUNCATE(salary, 0)) FROM employees;
+---------+----------------------------------+
| salary  | CHAR_LENGTH(TRUNCATE(salary, 0)) |
+---------+----------------------------------+
| 4500.00 |                                4 |
| 5200.00 |                                4 |
| 6700.00 |                                4 |
| 3800.00 |                                4 |
| 4000.00 |                                4 |
| 6000.00 |                                4 |
| 4900.00 |                                4 |
| 3100.00 |                                4 |
| 2700.00 |                                4 |
| 3600.00 |                                4 |
+---------+----------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT CURRENT_DATE();
+----------------+
| CURRENT_DATE() |
+----------------+
| 2025-08-03     |
+----------------+
1 row in set (0.00 sec)

mysql> SELECT first_name, DATEDIFF(CURRENT_DATE(), hire_date) FROM employees;
+------------+-------------------------------------+
| first_name | DATEDIFF(CURRENT_DATE(), hire_date) |
+------------+-------------------------------------+
| Alice      |                                3794 |
| Bob        |                                2598 |
| Carol      |                                4710 |
| David      |                                2037 |
| Eve        |                                2062 |
| Frank      |                                2948 |
| Grace      |                                3927 |
| Hank       |                                4550 |
| Ivy        |                                1434 |
| Jake       |                                1172 |
+------------+-------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT * FROM employees WHERE YEAR(hire_date) = YEAR(CURDATE());
Empty set (0.00 sec)

mysql> SELECT NOW();
+---------------------+
| NOW()               |
+---------------------+
| 2025-08-03 19:14:53 |
+---------------------+
1 row in set (0.00 sec)

mysql> SELECT hire_date, YEAR(hire_date), MONTH(hire_date), DAY(hire_date) FROM employees;
+------------+-----------------+------------------+----------------+
| hire_date  | YEAR(hire_date) | MONTH(hire_date) | DAY(hire_date) |
+------------+-----------------+------------------+----------------+
| 2015-03-15 |            2015 |                3 |             15 |
| 2018-06-23 |            2018 |                6 |             23 |
| 2012-09-10 |            2012 |                9 |             10 |
| 2020-01-05 |            2020 |                1 |              5 |
| 2019-12-11 |            2019 |               12 |             11 |
| 2017-07-08 |            2017 |                7 |              8 |
| 2014-11-02 |            2014 |               11 |              2 |
| 2013-02-17 |            2013 |                2 |             17 |
| 2021-08-30 |            2021 |                8 |             30 |
| 2022-05-19 |            2022 |                5 |             19 |
+------------+-----------------+------------------+----------------+
10 rows in set (0.00 sec)

mysql> SELECT * FROM employees WHERE hire_date < '2020-01-01';
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
| employee_id | first_name | last_name | email                     | hire_date  | salary  | department_id |
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
|         101 | Alice      | Johnson   | alice.johnson@company.com | 2015-03-15 | 4500.00 |             1 |
|         102 | Bob        | Smith     | bob.smith@company.com     | 2018-06-23 | 5200.00 |             3 |
|         103 | Carol      | Adams     | carol.adams@company.com   | 2012-09-10 | 6700.00 |             2 |
|         105 | Eve        | Martins   | eve.martins@company.com   | 2019-12-11 | 4000.00 |             3 |
|         106 | Frank      | Green     | frank.green@company.com   | 2017-07-08 | 6000.00 |             8 |
|         107 | Grace      | Brown     | grace.brown@company.com   | 2014-11-02 | 4900.00 |             5 |
|         108 | Hank       | Wilson    | hank.wilson@company.com   | 2013-02-17 | 3100.00 |             6 |
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
7 rows in set (0.00 sec)

mysql> SELECT * FROM projects WHERE end_date BETWEEN CURDATE() - INTERVAL 30 DAY AND CURDATE();
Empty set (0.00 sec)

mysql> SELECT project_name, DATEDIFF(end_date, start_date) FROM projects;
+---------------------------+--------------------------------+
| project_name              | DATEDIFF(end_date, start_date) |
+---------------------------+--------------------------------+
| HR Revamp                 |                            364 |
| Finance Automation        |                            350 |
| IT Infrastructure Upgrade |                           NULL |
| Marketing Blitz 2025      |                            149 |
| Legal Compliance          |                            184 |
| Customer Portal           |                            364 |
| Sales Booster             |                            364 |
| R&D Pilot                 |                           NULL |
| Procurement Tracker       |                            245 |
| Operations Streamline     |                            365 |
+---------------------------+--------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT CONCAT(MONTHNAME('2025-07-23'), ' ', DAY('2025-07-23'), ', ', YEAR('2025-07-23'));
+-----------------------------------------------------------------------------------+
| CONCAT(MONTHNAME('2025-07-23'), ' ', DAY('2025-07-23'), ', ', YEAR('2025-07-23')) |
+-----------------------------------------------------------------------------------+
| July 23, 2025                                                                     |
+-----------------------------------------------------------------------------------+
1 row in set (0.00 sec)

mysql> SELECT project_name, CASE WHEN end_date IS NULL THEN 'Ongoing' ELSE 'Ended' END FROM projects;
+---------------------------+------------------------------------------------------------+
| project_name              | CASE WHEN end_date IS NULL THEN 'Ongoing' ELSE 'Ended' END |
+---------------------------+------------------------------------------------------------+
| HR Revamp                 | Ended                                                      |
| Finance Automation        | Ended                                                      |
| IT Infrastructure Upgrade | Ongoing                                                    |
| Marketing Blitz 2025      | Ended                                                      |
| Legal Compliance          | Ended                                                      |
| Customer Portal           | Ended                                                      |
| Sales Booster             | Ended                                                      |
| R&D Pilot                 | Ongoing                                                    |
| Procurement Tracker       | Ended                                                      |
| Operations Streamline     | Ended                                                      |
+---------------------------+------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT salary,
    ->   CASE
    ->     WHEN salary > 70000 THEN 'High'
    ->     WHEN salary BETWEEN 50000 AND 70000 THEN 'Medium'
    ->     ELSE 'Low'
    ->   END
    -> FROM employees;
+---------+---------------------------------------------------------------------------------------------------------------------+
| salary  | CASE
    WHEN salary > 70000 THEN 'High'
    WHEN salary BETWEEN 50000 AND 70000 THEN 'Medium'
    ELSE 'Low'
  END |
+---------+---------------------------------------------------------------------------------------------------------------------+
| 4500.00 | Low                                                                                                                 |
| 5200.00 | Low                                                                                                                 |
| 6700.00 | Low                                                                                                                 |
| 3800.00 | Low                                                                                                                 |
| 4000.00 | Low                                                                                                                 |
| 6000.00 | Low                                                                                                                 |
| 4900.00 | Low                                                                                                                 |
| 3100.00 | Low                                                                                                                 |
| 2700.00 | Low                                                                                                                 |
| 3600.00 | Low                                                                                                                 |
+---------+---------------------------------------------------------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT COALESCE(email, 'No Email') FROM employees;
+-----------------------------+
| COALESCE(email, 'No Email') |
+-----------------------------+
| alice.johnson@company.com   |
| bob.smith@company.com       |
| carol.adams@company.com     |
| david.lee@company.com       |
| eve.martins@company.com     |
| frank.green@company.com     |
| grace.brown@company.com     |
| hank.wilson@company.com     |
| ivy.clark@company.com       |
| jake.white@company.com      |
+-----------------------------+
10 rows in set (0.00 sec)

mysql> SELECT first_name, CASE WHEN hire_date < '2015-01-01' THEN 'Veteran' ELSE 'New' END FROM employees;
+------------+------------------------------------------------------------------+
| first_name | CASE WHEN hire_date < '2015-01-01' THEN 'Veteran' ELSE 'New' END |
+------------+------------------------------------------------------------------+
| Alice      | New                                                              |
| Bob        | New                                                              |
| Carol      | Veteran                                                          |
| David      | New                                                              |
| Eve        | New                                                              |
| Frank      | New                                                              |
| Grace      | Veteran                                                          |
| Hank       | Veteran                                                          |
| Ivy        | New                                                              |
| Jake       | New                                                              |
+------------+------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT COALESCE(salary, 3000) FROM employees;
+------------------------+
| COALESCE(salary, 3000) |
+------------------------+
|                4500.00 |
|                5200.00 |
|                6700.00 |
|                3800.00 |
|                4000.00 |
|                6000.00 |
|                4900.00 |
|                3100.00 |
|                2700.00 |
|                3600.00 |
+------------------------+
10 rows in set (0.00 sec)

mysql> SELECT department_name, CASE WHEN department_name = 'IT' THEN 'Tech' WHEN department_name = 'HR' THEN 'Admin' ELSE 'Other' END FROM departments;
+--------------------------+--------------------------------------------------------------------------------------------------------+
| department_name          | CASE WHEN department_name = 'IT' THEN 'Tech' WHEN department_name = 'HR' THEN 'Admin' ELSE 'Other' END |
+--------------------------+--------------------------------------------------------------------------------------------------------+
| Human Resources          | Other                                                                                                  |
| Finance                  | Other                                                                                                  |
| Information Technology   | Other                                                                                                  |
| Marketing                | Other                                                                                                  |
| Legal                    | Other                                                                                                  |
| Operations               | Other                                                                                                  |
| Customer Service         | Other                                                                                                  |
| Sales                    | Other                                                                                                  |
| Research and Development | Other                                                                                                  |
| Procurement              | Other                                                                                                  |
+--------------------------+--------------------------------------------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT e.employee_id, CASE WHEN ep.project_id IS NULL THEN 'Unassigned' ELSE 'Assigned' END FROM employees e LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id;
+-------------+-----------------------------------------------------------------------+
| employee_id | CASE WHEN ep.project_id IS NULL THEN 'Unassigned' ELSE 'Assigned' END |
+-------------+-----------------------------------------------------------------------+
|         101 | Assigned                                                              |
|         102 | Assigned                                                              |
|         103 | Assigned                                                              |
|         104 | Assigned                                                              |
|         105 | Assigned                                                              |
|         106 | Assigned                                                              |
|         107 | Assigned                                                              |
|         108 | Assigned                                                              |
|         109 | Assigned                                                              |
|         110 | Assigned                                                              |
+-------------+-----------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT salary, CASE WHEN salary > 70000 THEN 'Band A' WHEN salary > 50000 THEN 'Band B' ELSE 'Band C' END FROM employees;
+---------+--------------------------------------------------------------------------------------------+
| salary  | CASE WHEN salary > 70000 THEN 'Band A' WHEN salary > 50000 THEN 'Band B' ELSE 'Band C' END |
+---------+--------------------------------------------------------------------------------------------+
| 4500.00 | Band C                                                                                     |
| 5200.00 | Band C                                                                                     |
| 6700.00 | Band C                                                                                     |
| 3800.00 | Band C                                                                                     |
| 4000.00 | Band C                                                                                     |
| 6000.00 | Band C                                                                                     |
| 4900.00 | Band C                                                                                     |
| 3100.00 | Band C                                                                                     |
| 2700.00 | Band C                                                                                     |
| 3600.00 | Band C                                                                                     |
+---------+--------------------------------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT project_name, CASE WHEN DATEDIFF(end_date, start_date) < 100 THEN 'Short' WHEN DATEDIFF(end_date, start_date) BETWEEN 100 AND 300 THEN 'Medium' ELSE 'Long' END FROM projects;
+---------------------------+---------------------------------------------------------------------------------------------------------------------------------------------------+
| project_name              | CASE WHEN DATEDIFF(end_date, start_date) < 100 THEN 'Short' WHEN DATEDIFF(end_date, start_date) BETWEEN 100 AND 300 THEN 'Medium' ELSE 'Long' END |
+---------------------------+---------------------------------------------------------------------------------------------------------------------------------------------------+
| HR Revamp                 | Long                                                                                                                                              |
| Finance Automation        | Long                                                                                                                                              |
| IT Infrastructure Upgrade | Long                                                                                                                                              |
| Marketing Blitz 2025      | Medium                                                                                                                                            |
| Legal Compliance          | Medium                                                                                                                                            |
| Customer Portal           | Long                                                                                                                                              |
| Sales Booster             | Long                                                                                                                                              |
| R&D Pilot                 | Long                                                                                                                                              |
| Procurement Tracker       | Medium                                                                                                                                            |
| Operations Streamline     | Long                                                                                                                                              |
+---------------------------+---------------------------------------------------------------------------------------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT employee_id, CASE WHEN MOD(employee_id, 2) = 0 THEN 'Even' ELSE 'Odd' END FROM employees;
+-------------+--------------------------------------------------------------+
| employee_id | CASE WHEN MOD(employee_id, 2) = 0 THEN 'Even' ELSE 'Odd' END |
+-------------+--------------------------------------------------------------+
|         101 | Odd                                                          |
|         102 | Even                                                         |
|         103 | Odd                                                          |
|         104 | Even                                                         |
|         105 | Odd                                                          |
|         106 | Even                                                         |
|         107 | Odd                                                          |
|         108 | Even                                                         |
|         109 | Odd                                                          |
|         110 | Even                                                         |
+-------------+--------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT CONCAT(COALESCE(first_name, 'NoName'), ' ', COALESCE(last_name, 'NoSurname')) FROM employees;
+-------------------------------------------------------------------------------+
| CONCAT(COALESCE(first_name, 'NoName'), ' ', COALESCE(last_name, 'NoSurname')) |
+-------------------------------------------------------------------------------+
| Alice Johnson                                                                 |
| Bob Smith                                                                     |
| Carol Adams                                                                   |
| David Lee                                                                     |
| Eve Martins                                                                   |
| Frank Green                                                                   |
| Grace Brown                                                                   |
| Hank Wilson                                                                   |
| Ivy Clark                                                                     |
| Jake White                                                                    |
+-------------------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT first_name, CASE WHEN LENGTH(first_name) > 10 THEN 'Long Name' ELSE 'Normal' END FROM employees;
+------------+----------------------------------------------------------------------+
| first_name | CASE WHEN LENGTH(first_name) > 10 THEN 'Long Name' ELSE 'Normal' END |
+------------+----------------------------------------------------------------------+
| Alice      | Normal                                                               |
| Bob        | Normal                                                               |
| Carol      | Normal                                                               |
| David      | Normal                                                               |
| Eve        | Normal                                                               |
| Frank      | Normal                                                               |
| Grace      | Normal                                                               |
| Hank       | Normal                                                               |
| Ivy        | Normal                                                               |
| Jake       | Normal                                                               |
+------------+----------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT email, CASE WHEN UPPER(email) LIKE '%TEST%' THEN 'Dummy' ELSE 'Real' END FROM employees;
+---------------------------+-------------------------------------------------------------------+
| email                     | CASE WHEN UPPER(email) LIKE '%TEST%' THEN 'Dummy' ELSE 'Real' END |
+---------------------------+-------------------------------------------------------------------+
| alice.johnson@company.com | Real                                                              |
| bob.smith@company.com     | Real                                                              |
| carol.adams@company.com   | Real                                                              |
| david.lee@company.com     | Real                                                              |
| eve.martins@company.com   | Real                                                              |
| frank.green@company.com   | Real                                                              |
| grace.brown@company.com   | Real                                                              |
| hank.wilson@company.com   | Real                                                              |
| ivy.clark@company.com     | Real                                                              |
| jake.white@company.com    | Real                                                              |
+---------------------------+-------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT first_name, CASE WHEN YEAR(hire_date) < 2015 THEN 'Senior' WHEN YEAR(hire_date) BETWEEN 2015 AND 2020 THEN 'Mid' ELSE 'Junior' END FROM employees;
+------------+------------------------------------------------------------------------------------------------------------------------+
| first_name | CASE WHEN YEAR(hire_date) < 2015 THEN 'Senior' WHEN YEAR(hire_date) BETWEEN 2015 AND 2020 THEN 'Mid' ELSE 'Junior' END |
+------------+------------------------------------------------------------------------------------------------------------------------+
| Alice      | Mid                                                                                                                    |
| Bob        | Mid                                                                                                                    |
| Carol      | Senior                                                                                                                 |
| David      | Mid                                                                                                                    |
| Eve        | Mid                                                                                                                    |
| Frank      | Mid                                                                                                                    |
| Grace      | Senior                                                                                                                 |
| Hank       | Senior                                                                                                                 |
| Ivy        | Junior                                                                                                                 |
| Jake       | Junior                                                                                                                 |
+------------+------------------------------------------------------------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT salary, CASE WHEN salary < 40000 THEN '10% Raise' WHEN salary < 60000 THEN '5% Raise' ELSE '2% Raise' END FROM employees;
+---------+---------------------------------------------------------------------------------------------------+
| salary  | CASE WHEN salary < 40000 THEN '10% Raise' WHEN salary < 60000 THEN '5% Raise' ELSE '2% Raise' END |
+---------+---------------------------------------------------------------------------------------------------+
| 4500.00 | 10% Raise                                                                                         |
| 5200.00 | 10% Raise                                                                                         |
| 6700.00 | 10% Raise                                                                                         |
| 3800.00 | 10% Raise                                                                                         |
| 4000.00 | 10% Raise                                                                                         |
| 6000.00 | 10% Raise                                                                                         |
| 4900.00 | 10% Raise                                                                                         |
| 3100.00 | 10% Raise                                                                                         |
| 2700.00 | 10% Raise                                                                                         |
| 3600.00 | 10% Raise                                                                                         |
+---------+---------------------------------------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT first_name, CASE WHEN MONTH(hire_date) = MONTH(CURDATE()) THEN 'Anniversary Month' ELSE 'Not Anniversary' END FROM employees;
+------------+---------------------------------------------------------------------------------------------------+
| first_name | CASE WHEN MONTH(hire_date) = MONTH(CURDATE()) THEN 'Anniversary Month' ELSE 'Not Anniversary' END |
+------------+---------------------------------------------------------------------------------------------------+
| Alice      | Not Anniversary                                                                                   |
| Bob        | Not Anniversary                                                                                   |
| Carol      | Not Anniversary                                                                                   |
| David      | Not Anniversary                                                                                   |
| Eve        | Not Anniversary                                                                                   |
| Frank      | Not Anniversary                                                                                   |
| Grace      | Not Anniversary                                                                                   |
| Hank       | Not Anniversary                                                                                   |
| Ivy        | Anniversary Month                                                                                 |
| Jake       | Not Anniversary                                                                                   |
+------------+---------------------------------------------------------------------------------------------------+
10 rows in set (0.00 sec)

mysql>