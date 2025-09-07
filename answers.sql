USE salesdb;

-- Question one -> INNER JOIN
SELECT e.firstName,
		e.lastName,
        e.email,
        e.officeCode
        
FROM employees e
JOIN offices o
ON e.officeCode = o.officeCode;


-- Question two -> LEFT JOIN

SELECT p.productName,
		p.productVendor,
        p.productLine

FROM products p
LEFT JOIN productlines pl
ON p.productLine = pl.productLine;

-- Question three -> RIGHT JOIN

SELECT o.orderdate,
	   o.shippedDate, 
       o.status,
       o.customerNumber
FROM orders o
RIGHT JOIN customers c
ON c.customerNumber = o.customerNumber
LIMIT 10;
