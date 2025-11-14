--Lista Product med Recept
SELECT
    BakedProductName AS Product,
    Instructions,
    PortionSize
FROM Products
    INNER JOIN Recipes ON Products.Id = Recipes.ProductsId;
------------------------------------------------------------------
--Lista Recept med råvaror och mängd

SELECT
    BakedProductName AS Product,
    ProductName AS RawMaterials,
    Quantity
FROM
    Recipes
    INNER JOIN Products ON Recipes.ProductsId = Products.Id
    INNER JOIN RecipesRawMaterials ON Recipes.Id = RecipesRawMaterials.RecipesId
    INNER JOIN RawMaterials ON RecipesRawMaterials.RawMaterialsId = RawMaterials.Id;
----------------------------------------------------------------------
--Lista Råvaror och deras leverantörer

SELECT Name, ProductName
FROM
    SuppliersRawMaterials
    INNER JOIN suppliers ON SuppliersRawMaterials.SuppliersId = suppliers.Id
    INNER JOIN RawMaterials ON SuppliersRawMaterials.RawMaterialsId = RawMaterials.Id;
-------------------------------------------------------------------------------
--Lista inköp
SELECT
    Name AS Supplier,
    ProductName AS RawMaterials,
    QuantityKg,
    UnitPrice,
    PurchaseDate
FROM
    Purchases
    INNER JOIN suppliers ON Purchases.SuppliersId = suppliers.Id
    INNER JOIN RawMaterials ON Purchases.RawMaterialsId = RawMaterials.Id;
---------------------------------------------------------------------------------
--Lista Produkt med råvaror med leverantör

SELECT
    BakedProductName AS Product,
    ProductName AS RawMaterials,
    Name AS Supplier
FROM
    RecipesRawMaterials
    INNER JOIN RawMaterials ON RecipesRawMaterials.RawMaterialsId = RawMaterials.Id
    INNER JOIN Recipes ON RecipesRawMaterials.RecipesId = Recipes.Id
    INNER JOIN Products ON Recipes.ProductsId = Products.Id
    INNER JOIN SuppliersRawMaterials ON RawMaterials.Id = SuppliersRawMaterials.RawMaterialsId
    INNER JOIN Suppliers ON SuppliersRawMaterials.SuppliersId = Suppliers.Id;
    
------------------------------------------------------------------------------------------