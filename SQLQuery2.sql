use chdb;

select * from sys.tables;

select * from items;

INSERT INTO items Values('panado 30 unit', 20.00, 8, 2, 4, 20, 50);

-- THIS DATA WONT BE INSERTED - INSERT INTO items Values('panado 30 unit', 20.00, 8, 2, 4, 20)
-- because the items table has 7 columns 

--	updating a few columns only 
INSERT INTO items (item_description, item_cost, quantity_on_hand) Values('disprin 0.2 units',30.0,8);

INSERT INTO items (item_description, primary_vendor_id, order_point) values ('alligerx 1.3 gram', 3, 22);

---IN microsoft sql server use IDENTITY (1,1) to autoincrement , (1,1) means you start at 1 and increment at 1
--in mysql use AUTO_INCREMENT to do the same thing


CREATE TABLE employees(employee_id INT PRIMARY KEY IDENTITY, employee_name VARCHAR(100), employee_department CHAR(3),
birth_date DATE, salary money check (salary >= 0) );


INSERT INTO employees VALUES ('Letlotlo Theko', 'SOF', '1999-12-10', 44000);

INSERT INTO employees Values ('thoko didiza', 'PLA', '1988-12-01', 2000),
('Julius Malema', 'OOP', '1983-03-03', 19000), ('Mbuyiseni Ndlozi', 'MKP', '1973-02-12', 10000); 

select * from employees; 

DELETE from employees where employee_id = 3 ;

UPDATE employees SET employee_name = 'Thoko Mokgalwa' where employee_id = 2;