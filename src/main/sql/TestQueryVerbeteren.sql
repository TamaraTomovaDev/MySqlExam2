# Drie tabellen samen toevoegen
select b.Id,
       b.Name as Beer,
       r.Name as Brewery,
       c.Category as Category,
       b.Price,
       b.Stock,
       b.Alcohol,
       b.Version,
       b.Image
from beers b
    inner join brewers r on b.BrewerId = r.Id
    inner join categories c on b.CategoryId = c.Id;

# Alle records tonen van Beers en Categories in de categorieën van 'Alcoholvrij' OF 'Light',
# namen 'J' bevatten OF moet de eerste twee karakters 'St' starten
# en het alcoholpercentage moet minder of gelijk aan 2% zijn
select b.Id,
       b.Name as BierName,
       b.BrewerId,
       c.Category,
       b.Price,
       b.Stock,
       b.Alcohol,
       b.Version,
       b.Image
from beers b
    inner join categories c on b.CategoryId = c.Id
WHERE c.Category in ('Alcoholvrij','Light')
      and (b.Name like '%J%' or b.Name like 'St%')
      and b.Alcohol <= 2;

# Alle records tonen van Beers, Brewers en Categories waar BierName is 'Boon'
select b.Id as BierID,
       b.Name as BierName,
       r.Name as BrewerName,
       c.Category as CategoryName,
       b.Price as BierPrice
from beers b
    left join brewers r on b.BrewerId = r.Id
    left join categories c on b.CategoryId = c.Id
where r.Name = 'Boon';


