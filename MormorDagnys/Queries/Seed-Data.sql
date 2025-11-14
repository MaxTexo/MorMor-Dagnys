INSERT INTO
    suppliers (
        Name,
        Address,
        ContactPerson,
        Phone,
        Email
    )
VALUES (
        'EriksGoods',
        'Storgatan 1',
        'Erik Eriksson',
        '072-1111111',
        'ErikEriksson@gmail.com'
    ),
    (
        'MartinsGoods',
        'Lillgatan 2',
        'Martin Martinsson',
        '072-2222222',
        'MartinMartinsson@gmail.com'
    ),
    (
        'DavidsGoods',
        'Mellanvägen 3',
        'David Davidsson',
        '072-3333333',
        'DavidDavidsson@gmail.com'
    );
---------------------------------------------------------------
INSERT INTO
    RawMaterials (
        ArticleNumber,
        ProductName,
        PricePerKg
    )
VALUES ('AA-111111', 'Socker', '35'),
    ('AA-222222', 'Vetemjöl', '10'),
    ('AA-333333', 'Smör', '100'),
    ('AA-444444', 'Mjölk', '9'),
    ('AA-555555', 'Kanel', '200'),
    ('AA-666666', 'Jäst', '76'),
    (
        'AA-7777777',
        'Pärlsocker',
        '31'
    );
----------------------------------------------
INSERT INTO
    SuppliersRawMaterials (SuppliersId, RawMaterialsId)
VALUES (1, 1),
    (1, 2),
    (1, 5),
    (1, 7),
    (2, 3),
    (2, 4),
    (2, 6),
    (3, 1),
    (3, 2),
    (3, 3),
    (3, 4),
    (3, 5),
    (3, 6),
    (3, 7);
------------------------------------------------

INSERT INTO
    Purchases (
        SuppliersId,
        RawMaterialsId,
        QuantityKg,
        UnitPrice,
        PurchaseDate
    )
VALUES (1, 1, 10, 35, '2025-01-01'),
    (2, 3, 20, 100, '2025-02-02'),
    (3, 7, 30, 31, '2025-03-03');
----------------------------------------------
INSERT INTO
    Products (BakedProductName, Description)
VALUES (
        'KanelBulle',
        'En bulle med kanel'
    ),
    (
        'ChokladBulle',
        'En bulle med choklad'
    ),
    (
        'Fralla',
        'En helt vanlig frukost fralla'
    ),
    ('Rågbröd', '"Nyttigt"');
----------------------------------------------

INSERT INTO
    Recipes (
        ProductsId,
        Instructions,
        PortionSize
    )
VALUES (
        1,
        'Mixa kanel och smör, blanda och baka',
        25
    ),
    (
        2,
        'Stoppa choklad in i bullen och så är det en Choklad bulle',
        20
    ),
    (
        3,
        'Mixa mjöl och jäst och låt det det jäsa, kör sen in det i ugnen',
        10
    ),
    (
        4,
        'Blanda Råget med brödet så är det färdigt',
        8
    );
----------------------------------------------------

INSERT INTO
    RecipesRawMaterials (
        RecipesId,
        RawMaterialsId,
        Quantity
    )
VALUES (1, 2, '2.0kg'),
    (1, 4, '0.5l'),
    (1, 5, '10g'),
    (1, 6, '50g'),
    (2, 2, '1kg'),
    (2, 6, '40g'),
    (3, 2, '3kg'),
    (3, 4, '0.5l'),
    (3, 6, '50g'),
    (4, 2, '20kg'),
    (4, 4, '1l');