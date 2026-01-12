-- Store Information about retail branches
CREATE TABLE branch_details (
	branch_code VARCHAR(10) PRIMARY KEY,
	branch_name VARCHAR(100),
	region_id INT,
	operation_start_date DATE,
	is_active BOOLEAN,
	max_capacity INT,
	last_renovation_date DATE
);

--inserting mock data dummy
BEGIN;

INSERT INTO branch_details
VALUES 
('BR001', 'Branch Jakarta Pusat', 1, '2015-03-12', TRUE, 120, '2022-06-15'),
('BR002', 'Branch Jakarta Selatan', 1, '2016-07-01', TRUE, 150, '2023-01-20'),
('BR003', 'Branch Bandung', 2, '2014-09-20', TRUE, 100, '2021-11-10'),
('BR004', 'Branch Surabaya', 3, '2013-05-18', TRUE, 180, '2020-08-05'),
('BR005', 'Branch Semarang', 3, '2017-02-10', TRUE, 90,  '2022-03-12'),
('BR006', 'Branch Yogyakarta', 2, '2018-06-25', TRUE, 80,  '2023-07-01'),
('BR007', 'Branch Medan', 4, '2012-11-30', TRUE, 140, '2019-09-18'),
('BR008', 'Branch Palembang', 4, '2019-01-14', TRUE, 70,  NULL),
('BR009', 'Branch Makassar', 5, '2016-04-22', FALSE, 110, '2021-05-30'),
('BR010', 'Branch Denpasar', 6, '2020-10-05', TRUE, 60,  NULL);

COMMIT;

SELECT *
FROM branch_details;
