DROP TABLE IF EXISTS Suppliers;

CREATE TABLE Suppliers (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name VARCHAR(30),
    Address VARCHAR(40),
    ContactPerson VARCHAR(30),
    Phone VARCHAR(15),
    Email VARCHAR(50)
);
---------------------------------------------------

DROP TABLE IF EXISTS RawMaterials;

CREATE TABLE RawMaterials (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    ArticleNumber VARCHAR(20) UNIQUE,
    ProductName VARCHAR(30),
    PricePerKg DOUBLE(10)
);
-----------------------------------------------------
DROP TABLE IF EXISTS SuppliersRawMaterials;

CREATE TABLE SuppliersRawMaterials (
    SuppliersId INTEGER NOT NULL,
    RawMaterialsId INTEGER NOT NULL,
    PRIMARY KEY (SuppliersId, RawMaterialsId),
    FOREIGN KEY (SuppliersId) REFERENCES Suppliers (Id),
    FOREIGN KEY (RawMaterialsId) REFERENCES RawMaterials (Id)
);
------------------------------------------------------------

DROP TABLE IF EXISTS Purchases;

CREATE TABLE Purchases (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    SuppliersId INTEGER NOT NULL,
    RawMaterialsId INTEGER NOT NULL,
    QuantityKg DOUBLE NOT NULL,
    UnitPrice DOUBLE NOT NULL,
    PurchaseDate DATETIME NOT NULL,
    FOREIGN KEY (SuppliersId) REFERENCES Suppliers (Id),
    FOREIGN KEY (RawMaterialsId) REFERENCES RAWMATERIALS (Id)
);
------------------------------------------------------------------
DROP TABLE IF EXISTS Products;

CREATE TABLE Products (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    BakedProductName VARCHAR(20),
    Description VARCHAR(100)
);
---------------------------------------------------------------------

DROP TABLE IF EXISTS Recipes;

CREATE TABLE Recipes (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    ProductsId INTEGER NOT NULL,
    Instructions VARCHAR(100),
    PortionSize INTEGER,
    FOREIGN KEY (ProductsId) REFERENCES Products (Id)
);
--------------------------------------------------------------
DROP TABLE IF EXISTS RecipesRawMaterials;

CREATE TABLE RecipesRawMaterials (
    RecipesId INTEGER NOT NULL,
    RawMaterialsId INTEGER NOT NULL,
    Quantity VARCHAR(9) NOT NULL,
    PRIMARY KEY (RecipesId, RawMaterialsId),
    FOREIGN KEY (RecipesId) REFERENCES Recipes (Id),
    FOREIGN KEY (RawMaterialsId) REFERENCES RawMaterials (Id)
);