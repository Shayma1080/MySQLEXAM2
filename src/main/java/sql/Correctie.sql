# 1
SELECT b.ID, b.Name AS Beer, r.name AS Brewery, c.Category AS Category, b.Price,
       b.Stock,
       b.Alcohol,
       b.Version,
       b.Image
FROM thebelgianbrewerydb.beers b
         INNER join thebelgianbrewerydb.brewers r ON b.BrewerId = r.Id
         INNER join thebelgianbrewerydb.categories c ON b.CategoryId = c.Id;

# 2
SELECT b.Id, b.Name AS BierName, BrewerId, category, b.price,b.Stock,b.Alcohol,b.Version,b.Image FROM beers b
INNER JOIN categories c ON b.CategoryId = c.Id
WHERE (c.Category='Alcoholvrij' OR c.Category='Light')
AND (b.name LIKE  'J%' OR b.Name LIKE 'ST%')
AND b.alcohol <=2;



# 3
SELECT b.Id AS BierID, b.Name AS BierName,br.Name AS BrewerName,c.Category,b.Price AS BierPrice FROM beers b
LEFT JOIN categories c ON b.CategoryId = c.Id
LEFT JOIN brewers br ON b.BrewerId = br.Id
WHERE br.Name = 'Boon';






