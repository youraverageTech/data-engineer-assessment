
-- Product catalog with hierarchical categories
CREATE TABLE product_hierarchy (
	product_code VARCHAR(20) PRIMARY KEY,
	product_name VARCHAR(100),
	category_l1 VARCHAR(50),
	category_l2 VARCHAR(50),
	category_l3 VARCHAR(50),
	unit_cost DECIMAL(12,2),
	unit_price DECIMAL(12,2),
	supplier_id VARCHAR(10),
	minimum_stock INT,
	is_perishable BOOLEAN
);

-- inserting mock data dummy
BEGIN;

INSERT INTO product_hierarchy
VALUES
-- ===================== FURNITURE (NON-PERISHABLE) =====================
('IKP001','LACK Coffee Table','Furniture','Living Room','Table',250000.00,399000.00,'SUP01',40,FALSE),
('IKP002','BILLY Bookcase','Furniture','Living Room','Bookcase',650000.00,899000.00,'SUP02',25,FALSE),
('IKP003','KALLAX Shelf Unit','Furniture','Living Room','Shelf Unit',1200000.00,1599000.00,'SUP02',20,FALSE),
('IKP004','POÄNG Armchair','Furniture','Living Room','Chair',1100000.00,1499000.00,'SUP03',18,FALSE),
('IKP005','LANDSKRONA Sofa 3-seat','Furniture','Living Room','Sofa',5200000.00,6999000.00,'SUP03',8,FALSE),
('IKP006','MALM Bed Frame Queen','Furniture','Bedroom','Bed',2400000.00,3299000.00,'SUP04',12,FALSE),
('IKP007','HEMNES Nightstand','Furniture','Bedroom','Nightstand',850000.00,1199000.00,'SUP04',20,FALSE),
('IKP008','PAX Wardrobe Frame','Furniture','Bedroom','Wardrobe',3100000.00,4299000.00,'SUP04',10,FALSE),
('IKP009','MARKUS Office Chair','Furniture','Workspace','Chair',2100000.00,2999000.00,'SUP05',16,FALSE),
('IKP010','LINNMON Desk','Furniture','Workspace','Desk',450000.00,699000.00,'SUP05',30,FALSE),
-- ===================== HOME ACCESSORIES =====================
('IKP011','RÅSKOG Utility Cart','Home Accessories','Storage','Trolley',550000.00,799000.00,'SUP06',35,FALSE),
('IKP012','SKUBB Storage Box','Home Accessories','Storage','Box',220000.00,349000.00,'SUP06',60,FALSE),
('IKP013','FÄRGKLAR Dinner Plate','Home Accessories','Dining','Tableware',35000.00,59000.00,'SUP06',200,FALSE),
-- ===================== LIGHTING =====================
('IKP014','SINNERLIG Pendant Lamp','Lighting','Ceiling','Pendant Lamp',650000.00,999000.00,'SUP07',25,FALSE),
('IKP015','RANARP Floor Lamp','Lighting','Floor','Floor Lamp',900000.00,1399000.00,'SUP07',18,FALSE),
-- ===================== FOOD (PERISHABLE) =====================
('IKP016','HUVUDROLL Meatballs Frozen','Food','Frozen Food','Meatballs',45000.00,69000.00,'SUP08',150,TRUE),
('IKP017','SALMON Fillet Frozen','Food','Frozen Food','Seafood',85000.00,119000.00,'SUP08',120,TRUE),
('IKP018','KAFFEREP Cinnamon Bun','Food','Bakery','Pastry',9000.00,15000.00,'SUP09',300,TRUE),
('IKP019','ALLEMANSRÄTTEN Organic Jam','Food','Condiments','Jam',25000.00,39000.00,'SUP09',180,TRUE),
-- ===================== PLANTS (PERISHABLE) =====================
('IKP020','FEJKA Artificial Plant','Plants','Decorative','Artificial',120000.00,199000.00,'SUP10',80,FALSE),
('IKP021','MONSTERA Potted Plant','Plants','Indoor','Live Plant',90000.00,149000.00,'SUP10',60,TRUE),
('IKP022','HERBS Basil Plant','Plants','Edible','Herbs',25000.00,39000.00,'SUP10',100,TRUE),
-- ===================== TEXTILE & CARE =====================
('IKP023','ÄNGSLILJA Bed Sheet Set','Textile','Bedroom','Bedsheet',280000.00,449000.00,'SUP11',70,FALSE),
('IKP024','SKÖLJ Fabric Softener','Textile Care','Laundry','Softener',18000.00,29000.00,'SUP12',200,TRUE),
-- ===================== KITCHEN =====================
('IKP025','BEKVÄM Kitchen Cart','Furniture','Kitchen','Trolley',900000.00,1299000.00,'SUP13',20,FALSE);

COMMIT;

SELECT *
FROM product_hierarchy;
