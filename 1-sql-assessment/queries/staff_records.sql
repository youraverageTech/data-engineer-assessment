-- Staff Information across braches
CREATE TABLE staff_records (
	staff_id VARCHAR(15) PRIMARY KEY,
	branch_code VARCHAR(10),
	join_date DATE,
	role_code VARCHAR(5),
	base_salary DECIMAL(12,2),
	supervisor_id VARCHAR(15),
	resignation_date DATE,
	performance_score DECIMAL(3,2),
	FOREIGN KEY (branch_code) REFERENCES branch_details(branch_code)
);

-- inserting mock data dummy
BEGIN;

INSERT INTO staff_records
VALUES
('STF001', 'BR001', '2019-01-15', 'MGR', 12000000.00, NULL,       NULL,        4.50),
('STF002', 'BR001', '2020-03-10', 'STF', 7000000.00,  'STF001',  NULL,        4.10),
('STF003', 'BR002', '2018-07-22', 'MGR', 12500000.00, NULL,       NULL,        4.70),
('STF004', 'BR002', '2021-02-01', 'STF', 6800000.00,  'STF003',  NULL,        3.95),
('STF005', 'BR003', '2017-09-18', 'MGR', 11000000.00, NULL,       NULL,        4.30),
('STF006', 'BR003', '2019-11-05', 'STF', 6500000.00,  'STF005',  NULL,        4.00),
('STF007', 'BR004', '2016-05-12', 'MGR', 13000000.00, NULL,       NULL,        4.60),
('STF008', 'BR004', '2020-08-20', 'STF', 7200000.00,  'STF007',  NULL,        4.20),
('STF009', 'BR009', '2015-04-01', 'STF', 6000000.00,  'STF007',  '2023-12-31', 3.40),
('STF010','BR010', '2021-06-14', 'STF', 6400000.00,  'STF003',  NULL,        4.05),
('STF011', 'BR005', '2019-04-08', 'MGR', 10800000.00, NULL,       NULL,        4.25),
('STF012', 'BR005', '2020-09-14', 'STF', 6200000.00,  'STF011',  NULL,        3.90),
('STF013', 'BR006', '2021-01-20', 'MGR', 10500000.00, NULL,       NULL,        4.15),
('STF014', 'BR006', '2022-03-11', 'STF', 6000000.00,  'STF013',  NULL,        3.85),
('STF015', 'BR007', '2016-10-05', 'MGR', 11500000.00, NULL,       NULL,        4.40),
('STF016', 'BR007', '2018-12-17', 'STF', 6700000.00,  'STF015',  NULL,        4.05),
('STF017', 'BR008', '2020-06-29', 'MGR', 10200000.00, NULL,       NULL,        4.00),
('STF018', 'BR008', '2021-08-09', 'STF', 5800000.00,  'STF017',  NULL,        3.75),
('STF019', 'BR009', '2017-02-13', 'MGR', 11200000.00, NULL,       '2022-10-31', 3.60),
('STF020', 'BR010','2022-11-01', 'STF', 5900000.00,  'STF010',  NULL,        4.10);

COMMIT;

SELECT *
FROM staff_records;