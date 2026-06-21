#query1 :SHOW TABLES;

#query2 View Customer Data
SELECT * FROM Customer;

#Purpose: Display all customer records.

#query3: View Invoice Data
SELECT * FROM Invoice;

#Purpose: Display all invoice records.

#query4: Filter Customers from Brazil
SELECT *
FROM Customer
WHERE Country='Brazil';

#Purpose: Show customers from Brazil.

#query5: Sort Customers
SELECT *
FROM Customer
ORDER BY FirstName;

#Purpose: Sort customers alphabetically.

#query6: Join Customer and Invoice Tables
SELECT Customer.FirstName,
Customer.LastName,
Invoice.InvoiceDate,
Invoice.Total
FROM Customer
JOIN Invoice
ON Customer.CustomerId = Invoice.CustomerId;

#Purpose: Show customer names with their invoice details.

#query7: Count Total Customers
SELECT COUNT(*) AS TotalCustomers
FROM Customer;

#Purpose: Count the number of customers.

#query8 Average Invoice Amount
SELECT AVG(Total) AS AverageInvoice
FROM Invoice;

#Purpose: Calculate the average invoice amount.

