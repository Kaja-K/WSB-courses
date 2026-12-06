-- 1. IS NOT NULL + sortowanie malejące: adresy z wypełnioną drugą linią, miasta Z -> A
SELECT City, AddressLine2 FROM Person.Address WHERE AddressLine2 IS NOT NULL ORDER BY City DESC;

-- 2. ISNULL + alias (AS): zamiana NULL w rozmiarze produktu na 'brak danych'
SELECT Name, Size, ISNULL(Size, 'brak danych') AS Rozmiar2 FROM Production.Product;

-- 3. Funkcje agregujące MIN i MAX: data urodzenia najstarszego i najmłodszego pracownika
SELECT MIN(BirthDate) AS najstarszy, MAX(BirthDate) AS najmlodszy FROM HumanResources.Employee;

-- 4. COUNT(*) vs COUNT(kolumna): wszystkie wiersze vs wiersze bez NULL w OrganizationLevel
SELECT COUNT(*), COUNT(OrganizationLevel) FROM HumanResources.Employee;

-- 5. WHERE + GROUP BY + COUNT: liczba pracownic (tylko płeć F)
SELECT Gender, COUNT(Gender) AS ile FROM HumanResources.Employee WHERE Gender = 'F' GROUP BY Gender;

-- 6. GROUP BY + COUNT: liczba pracowników w podziale na płeć
SELECT Gender, COUNT(Gender) AS ile FROM HumanResources.Employee GROUP BY Gender;

-- 7. GROUP BY + MIN/MAX: najstarszy i najmłodszy pracownik na każdym stanowisku
SELECT JobTitle, MIN(BirthDate) AS 'Najstarszy pracownik', MAX(BirthDate) AS 'Najmlodszy pracownik' FROM HumanResources.Employee GROUP BY JobTitle;

-- 8. Działania na agregatach + ORDER BY po aliasie: max, min i różnica cen wg koloru
SELECT Color, MAX(ListPrice) AS 'NajwyższaCena', MIN(ListPrice) AS 'NajniższaCena', MAX(ListPrice) - MIN(ListPrice) AS RóżnicaCen FROM Production.Product GROUP BY Color ORDER BY RóżnicaCen DESC;

-- 9. SUM i AVG + WHERE przed GROUP BY: suma i średnia cen wg koloru (bez NULL)
SELECT Color, SUM(ListPrice) AS 'Suma', AVG(ListPrice) AS 'Średnia' FROM Production.Product WHERE Color IS NOT NULL GROUP BY Color ORDER BY Suma;

-- 10. WHERE (IS NOT NULL + LIKE '__l%') + GROUP BY: kolory mające 'l' na 3. pozycji
SELECT Color, COUNT(Color) AS kolor FROM Production.Product WHERE Color IS NOT NULL AND Color LIKE '__l%' GROUP BY Color ORDER BY Color DESC;

-- 11. Funkcje daty YEAR, MONTH, DAY: wyciąganie roku, miesiąca i dnia z daty urodzenia
SELECT BirthDate, YEAR(BirthDate) AS rok, MONTH(BirthDate) AS miesiac, DAY(BirthDate) AS dzien FROM HumanResources.Employee;

-- 12. GETDATE() + YEAR(): rocznikowy wiek pracowników
SELECT BirthDate, YEAR(GETDATE()) - YEAR(BirthDate) AS wiek FROM HumanResources.Employee;

-- 13. GROUP BY po funkcji daty: liczba zatrudnionych w poszczególnych latach
SELECT YEAR(HireDate) AS rok, COUNT(*) FROM HumanResources.Employee GROUP BY YEAR(HireDate) ORDER BY rok DESC;

-- 14. HAVING (filtrowanie po agregacji): lata, w których zatrudniono ponad 30 osób
SELECT YEAR(HireDate) AS rok, COUNT(*) FROM HumanResources.Employee GROUP BY YEAR(HireDate) HAVING COUNT(*) > 30 ORDER BY rok DESC;