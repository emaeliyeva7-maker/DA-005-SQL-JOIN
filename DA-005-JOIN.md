# DA-005: SQL — JOIN Sorğuları və Biznes Sualları

## 1. JOIN nədir?

SQL-də `JOIN` müxtəlif cədvəllərdə saxlanılan məlumatları əlaqəli sütunlar vasitəsilə birləşdirmək üçün istifadə olunur. Northwind verilənlər bazasında müştərilər, sifarişlər, məhsullar və kateqoriyalar ayrı cədvəllərdə saxlanılır. JOIN bu məlumatları birlikdə təhlil etməyə imkan verir.

## 2. JOIN növləri

### INNER JOIN

`INNER JOIN` iki cədvəldə əlaqələndirici sütun üzrə uyğun gələn sətirləri qaytarır. Uyğunluğu olmayan sətirlər nəticəyə daxil edilmir.

**Real misal:** `Orders` və `Customers` cədvəllərini `CustomerID` ilə birləşdirərək sifarişləri müştəri adları ilə göstərmək.

```sql
SELECT o.OrderID, c.FirstName, c.LastName
FROM Orders o
INNER JOIN Customers c
    ON o.CustomerID = c.CustomerID;
```

### LEFT JOIN

`LEFT JOIN` sol cədvəlin bütün sətirlərini qaytarır. Sağ cədvəldə uyğun sətir varsa, onun məlumatları da göstərilir. Uyğunluq yoxdursa, sağ cədvəlin sütunları `NULL` olur.

**Real misal:** bütün müştəriləri, sifariş verməyən müştərilər də daxil olmaqla, göstərmək.

```sql
SELECT c.CustomerID, c.FirstName, o.OrderID
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID;
```

### RIGHT JOIN

`RIGHT JOIN` sağ cədvəlin bütün sətirlərini qaytarır. Sol cədvəldə uyğun sətir yoxdursa, sol cədvəlin sütunları `NULL` olur.

**Real misal:** sağ tərəfdəki cədvəl bütün məhsulları ehtiva edirsə, bütün məhsulları və uyğun sifariş detallarını göstərmək.

```sql
SELECT p.ProductID, p.ProductName, od.OrderID
FROM OrderDetails od
RIGHT JOIN Products p
    ON od.ProductID = p.ProductID;
```

## 3. Northwind cədvəlləri arasındakı əlaqələr

Northwind verilənlər bazasında cədvəllər əsasən Primary Key və Foreign Key sütunları vasitəsilə əlaqələndirilir.

| Cədvəllər | Əlaqələndirən sütun | İzah |
|---|---|---|
| Customers — Orders | CustomerID | Müştərinin sifarişlərini müəyyən edir |
| Orders — OrderDetails | OrderID | Sifarişin məhsul sətirlərini müəyyən edir |
| OrderDetails — Products | ProductID | Sifariş sətrindəki məhsulu müəyyən edir |
| Products — Categories | CategoryID | Məhsulun aid olduğu kateqoriyanı müəyyən edir |

### Orders və Customers əlaqəsi

`Orders` cədvəlindəki `CustomerID` sütunu sifarişi verən müştərini göstərir. Bu sütun `Customers` cədvəlindəki `CustomerID` ilə birləşdirilir.

## 4. JOIN istifadə etməyin biznes məqsədi

JOIN müxtəlif cədvəllərdə olan məlumatları bir hesabatda birləşdirməyə imkan verir. Məsələn:

- Müştəri və sifariş məlumatlarını birlikdə təhlil etmək.
- Məhsulların satış miqdarını hesablamaq.
- Kateqoriyalar üzrə gəliri müqayisə etmək.
- Müştərilərin alış davranışını araşdırmaq.
- Satış və sifariş hesabatları hazırlamaq.

## 5. Nəticə

JOIN SQL-də əlaqəli cədvəllərdən məlumat əldə etmək üçün vacib vasitədir. `INNER JOIN` yalnız uyğun sətirləri, `LEFT JOIN` sol cədvəlin bütün sətirlərini, `RIGHT JOIN` isə sağ cədvəlin bütün sətirlərini göstərir. Northwind-də bu əlaqələr müştərilər, sifarişlər, məhsullar və kateqoriyalar üzrə biznes hesabatları hazırlamağa kömək edir.
