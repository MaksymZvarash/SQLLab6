USE PawnshopDB;

-- 1) Вивести інформацію про здачу товарів у ломбард, вказавши назву категорії товарів,
-- прізвище та ім’я клієнта, дату здачі товару у ломбард.
SELECT 
    i.Category AS CategoryName,
    CONCAT(c.LastName, ' ', c.FirstName) AS ClientName,
    con.ContractDate AS SubmissionDate
FROM Contract con
JOIN Client c ON c.ClientID = con.ClientID
JOIN Item i ON i.ItemID = con.ItemID;

-- 2) Вивести інформацію про клієнтів, дата народження яких знаходиться у вказаному діапазоні.
SELECT *
FROM Client
WHERE BirthDate BETWEEN '1990-01-01' AND '2000-12-31'; -- можна вказати інші дати

-- 3) Вивести назви товарів, які були здані в ломбард, вказавши дату здачі та суму за товар,
-- якщо ця сума не перевищує вказаного значення. Відсортувати результат за назвою товару.
SELECT 
    i.Name AS ItemName,
    con.ContractDate AS SubmissionDate,
    con.LoanAmount AS LoanSum
FROM Contract con
JOIN Item i ON i.ItemID = con.ItemID
WHERE con.LoanAmount <= 7000 -- можна вказати інше значення
ORDER BY i.Name;

-- 4) Вивести назви категорій товарів, прізвище та ім’я клієнта, а також комісійні,
-- значення яких знаходяться серед перерахованих (хоча б три значення).
SELECT
    i.Category,
    CONCAT(c.LastName, ' ', c.FirstName) AS ClientName,
    con.Commission
FROM Contract con
JOIN Client c ON c.ClientID = con.ClientID
JOIN Item i ON i.ItemID = con.ItemID
WHERE con.Commission IN (100, 150, 200); -- можна вказати інші значення

-- 5) Для кожної із категорій товарів вивести загальну суму.
SELECT 
    i.Category,
    SUM(con.LoanAmount) AS TotalLoanSum
FROM Contract con
JOIN Item i ON i.ItemID = con.ItemID
GROUP BY i.Category;

-- 6) Для кожної із категорій товарів вивести середню суму за товари, ціна яких не перевищує вказаного значення.
SELECT 
    i.Category,
    AVG(con.LoanAmount) AS AvgLoan
FROM Contract con
JOIN Item i ON i.ItemID = con.ItemID
WHERE con.LoanAmount <= 9000 -- можна вказати інше значення
GROUP BY i.Category;

-- 7) Для кожної із категорій товарів вивести суму комісійних за товари, для яких ця сума не перевищує вказаного значення,
-- а дата здачі знаходиться у вказаному діапазоні. Відсортувати результат за спаданням категорії товарів.
SELECT 
    i.Category,
    SUM(con.Commission) AS TotalCommission
FROM Contract con
JOIN Item i ON i.ItemID = con.ItemID
WHERE 
    con.Commission <= 500 -- можна вказати інший поріг
    AND con.ContractDate BETWEEN '2025-06-01' AND '2025-09-01' -- можна вказати інші дати
GROUP BY i.Category
ORDER BY i.Category DESC;

-- 8) Для кожного клієнта вивести середню суму за товари, вартість яких не перевищує вказаного значення,
-- а категорія зданих товарів знаходиться серед перерахованих (хоча б три значення).
SELECT
    c.ClientID,
    CONCAT(c.LastName, ' ', c.FirstName) AS ClientName,
    AVG(con.LoanAmount) AS AvgLoan
FROM Contract con
JOIN Client c ON c.ClientID = con.ClientID
JOIN Item i ON i.ItemID = con.ItemID
WHERE 
    con.LoanAmount <= 10000 -- можна вказати інше значення
    AND i.Category IN ('Одяг', 'Техніка', 'Ювелірні вироби') -- категорії товарів на перевірку
GROUP BY c.ClientID;

-- 1. Вивести інформацію про здані у ломбард речі із мінімальною вартістю.
SELECT *
FROM Item
WHERE EstimatedValue = (SELECT MIN(EstimatedValue) FROM Item);

-- 2. Вивести інформацію про здані у ломбард речі, вартість яких не є мінімальною.
SELECT *
FROM Item
WHERE EstimatedValue > (SELECT MIN(EstimatedValue) FROM Item);

-- 3. Вивести інформацію про здані у ломбард речі, вартість яких менша від середньої вартості.
SELECT *
FROM Item
WHERE EstimatedValue < (SELECT AVG(EstimatedValue) FROM Item);

-- 4. Вивести інформацію про здані у ломбард речі, вартість яких не більша від вказаної.
SELECT *
FROM Item
WHERE EstimatedValue <= 6000; -- можна вказати інше значення

-- 5. Вивести інформацію про здані у ломбард речі із вказаною вартістю, відсортувавши їх за вартістю.
SELECT *
FROM Item
WHERE EstimatedValue = 8000 -- можна вказати інше значення
ORDER BY EstimatedValue;
