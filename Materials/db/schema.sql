USE master;
GO
IF DB_ID(N'StroyMaterialy') IS NULL EXEC(N'CREATE DATABASE [StroyMaterialy]');
GO
USE [StroyMaterialy];
GO

SET XACT_ABORT ON;
BEGIN TRAN;
IF OBJECT_ID(N'dbo.Products', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Roles (RoleId int IDENTITY PRIMARY KEY, RoleName nvarchar(100) NOT NULL UNIQUE);
    CREATE TABLE dbo.Units (UnitId int IDENTITY PRIMARY KEY, UnitName nvarchar(100) NOT NULL UNIQUE);
    CREATE TABLE dbo.Categories (CategoryId int IDENTITY PRIMARY KEY, CategoryName nvarchar(100) NOT NULL UNIQUE);
    CREATE TABLE dbo.Suppliers (SupplierId int IDENTITY PRIMARY KEY, SupplierName nvarchar(100) NOT NULL UNIQUE);
    CREATE TABLE dbo.Manufacturers (ManufacturerId int IDENTITY PRIMARY KEY, ManufacturerName nvarchar(100) NOT NULL UNIQUE);
    CREATE TABLE dbo.PickupPoints (PickupPointId int IDENTITY PRIMARY KEY, Address nvarchar(255) NOT NULL);
    CREATE TABLE dbo.OrderStatuses (StatusId int IDENTITY PRIMARY KEY, StatusName nvarchar(100) NOT NULL UNIQUE);
    CREATE TABLE dbo.Users (
        UserId int IDENTITY PRIMARY KEY, RoleId int NOT NULL REFERENCES dbo.Roles(RoleId),
        FullName nvarchar(100) NOT NULL, Login nvarchar(100) NOT NULL UNIQUE, Password nvarchar(50) NOT NULL
    );
    CREATE TABLE dbo.Products (
        ProductArticle nvarchar(10) PRIMARY KEY, ProductName nvarchar(200) NOT NULL,
        UnitId int NOT NULL REFERENCES dbo.Units(UnitId), Price decimal(10,2) NOT NULL CHECK (Price >= 0),
        SupplierId int NOT NULL REFERENCES dbo.Suppliers(SupplierId),
        ManufacturerId int NOT NULL REFERENCES dbo.Manufacturers(ManufacturerId),
        CategoryId int NOT NULL REFERENCES dbo.Categories(CategoryId),
        Discount int NOT NULL CHECK (Discount BETWEEN 0 AND 100),
        StockQuantity int NOT NULL CHECK (StockQuantity >= 0), Description nvarchar(max), Photo nvarchar(100)
    );
    CREATE TABLE dbo.Orders (
        OrderId int PRIMARY KEY, OrderDate date NOT NULL, DeliveryDate date NOT NULL,
        PickupPointId int NOT NULL REFERENCES dbo.PickupPoints(PickupPointId),
        ClientId int NOT NULL REFERENCES dbo.Users(UserId), ReceiveCode int NOT NULL,
        StatusId int NOT NULL REFERENCES dbo.OrderStatuses(StatusId)
    );
    CREATE TABLE dbo.OrderItems (
        OrderId int NOT NULL REFERENCES dbo.Orders(OrderId),
        ProductArticle nvarchar(10) NOT NULL REFERENCES dbo.Products(ProductArticle),
        Quantity int NOT NULL CHECK (Quantity > 0),
        PRIMARY KEY (OrderId, ProductArticle)
    );
    INSERT dbo.Roles (RoleName) VALUES (N'Администратор');
    INSERT dbo.Roles (RoleName) VALUES (N'Менеджер');
    INSERT dbo.Roles (RoleName) VALUES (N'Авторизированный клиент');
    INSERT dbo.Units (UnitName) VALUES (N'шт.');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'М500');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Изостронг');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Knauf');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'MixMaster');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'ЛСР');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'ВОЛМА');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Vinylon');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Павловский завод');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Weber');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Hesler');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Armero');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Wenzo Roma');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'KILIMGRIN');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Исток');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'RUIZ');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Husqvarna');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Delta');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'М500');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Изостронг');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Knauf');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'MixMaster');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'ЛСР');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'ВОЛМА');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Vinylon');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Павловский завод');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Weber');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Hesler');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Armero');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Wenzo Roma');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'KILIMGRIN');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Исток');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'RUIZ');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Husqvarna');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Delta');
    INSERT dbo.Categories (CategoryName) VALUES (N'Общестроительные материалы');
    INSERT dbo.Categories (CategoryName) VALUES (N'Стеновые и фасадные материалы');
    INSERT dbo.Categories (CategoryName) VALUES (N'Сухие строительные смеси и гидроизоляция');
    INSERT dbo.Categories (CategoryName) VALUES (N'Ручной инструмент');
    INSERT dbo.Categories (CategoryName) VALUES (N'Защита лица, глаз, головы');
    INSERT dbo.OrderStatuses (StatusName) VALUES (N'Завершен');
    INSERT dbo.OrderStatuses (StatusName) VALUES (N'Новый');
    INSERT dbo.PickupPoints (Address) VALUES (N'420151, г. Лесной, ул. Вишневая, 32');
    INSERT dbo.PickupPoints (Address) VALUES (N'125061, г. Лесной, ул. Подгорная, 8');
    INSERT dbo.PickupPoints (Address) VALUES (N'630370, г. Лесной, ул. Шоссейная, 24');
    INSERT dbo.PickupPoints (Address) VALUES (N'400562, г. Лесной, ул. Зеленая, 32');
    INSERT dbo.PickupPoints (Address) VALUES (N'614510, г. Лесной, ул. Маяковского, 47');
    INSERT dbo.PickupPoints (Address) VALUES (N'410542, г. Лесной, ул. Светлая, 46');
    INSERT dbo.PickupPoints (Address) VALUES (N'620839, г. Лесной, ул. Цветочная, 8');
    INSERT dbo.PickupPoints (Address) VALUES (N'443890, г. Лесной, ул. Коммунистическая, 1');
    INSERT dbo.PickupPoints (Address) VALUES (N'603379, г. Лесной, ул. Спортивная, 46');
    INSERT dbo.PickupPoints (Address) VALUES (N'603721, г. Лесной, ул. Гоголя, 41');
    INSERT dbo.PickupPoints (Address) VALUES (N'410172, г. Лесной, ул. Северная, 13');
    INSERT dbo.PickupPoints (Address) VALUES (N'614611, г. Лесной, ул. Молодежная, 50');
    INSERT dbo.PickupPoints (Address) VALUES (N'454311, г.Лесной, ул. Новая, 19');
    INSERT dbo.PickupPoints (Address) VALUES (N'660007, г.Лесной, ул. Октябрьская, 19');
    INSERT dbo.PickupPoints (Address) VALUES (N'603036, г. Лесной, ул. Садовая, 4');
    INSERT dbo.PickupPoints (Address) VALUES (N'394060, г.Лесной, ул. Фрунзе, 43');
    INSERT dbo.PickupPoints (Address) VALUES (N'410661, г. Лесной, ул. Школьная, 50');
    INSERT dbo.PickupPoints (Address) VALUES (N'625590, г. Лесной, ул. Коммунистическая, 20');
    INSERT dbo.PickupPoints (Address) VALUES (N'625683, г. Лесной, ул. 8 Марта');
    INSERT dbo.PickupPoints (Address) VALUES (N'450983, г.Лесной, ул. Комсомольская, 26');
    INSERT dbo.PickupPoints (Address) VALUES (N'394782, г. Лесной, ул. Чехова, 3');
    INSERT dbo.PickupPoints (Address) VALUES (N'603002, г. Лесной, ул. Дзержинского, 28');
    INSERT dbo.PickupPoints (Address) VALUES (N'450558, г. Лесной, ул. Набережная, 30');
    INSERT dbo.PickupPoints (Address) VALUES (N'344288, г. Лесной, ул. Чехова, 1');
    INSERT dbo.PickupPoints (Address) VALUES (N'614164, г.Лесной,  ул. Степная, 30');
    INSERT dbo.PickupPoints (Address) VALUES (N'394242, г. Лесной, ул. Коммунистическая, 43');
    INSERT dbo.PickupPoints (Address) VALUES (N'660540, г. Лесной, ул. Солнечная, 25');
    INSERT dbo.PickupPoints (Address) VALUES (N'125837, г. Лесной, ул. Шоссейная, 40');
    INSERT dbo.PickupPoints (Address) VALUES (N'125703, г. Лесной, ул. Партизанская, 49');
    INSERT dbo.PickupPoints (Address) VALUES (N'625283, г. Лесной, ул. Победы, 46');
    INSERT dbo.PickupPoints (Address) VALUES (N'614753, г. Лесной, ул. Полевая, 35');
    INSERT dbo.PickupPoints (Address) VALUES (N'426030, г. Лесной, ул. Маяковского, 44');
    INSERT dbo.PickupPoints (Address) VALUES (N'450375, г. Лесной ул. Клубная, 44');
    INSERT dbo.PickupPoints (Address) VALUES (N'625560, г. Лесной, ул. Некрасова, 12');
    INSERT dbo.PickupPoints (Address) VALUES (N'630201, г. Лесной, ул. Комсомольская, 17');
    INSERT dbo.PickupPoints (Address) VALUES (N'190949, г. Лесной, ул. Мичурина, 26');
    INSERT dbo.Users (RoleId, FullName, Login, Password) VALUES (1, N'Учебный пользователь 1', N'demo1@example.invalid', N'Demo-UP02-1');
    INSERT dbo.Users (RoleId, FullName, Login, Password) VALUES (1, N'Учебный пользователь 2', N'demo2@example.invalid', N'Demo-UP02-2');
    INSERT dbo.Users (RoleId, FullName, Login, Password) VALUES (1, N'Учебный пользователь 3', N'demo3@example.invalid', N'Demo-UP02-3');
    INSERT dbo.Users (RoleId, FullName, Login, Password) VALUES (2, N'Учебный пользователь 4', N'demo4@example.invalid', N'Demo-UP02-4');
    INSERT dbo.Users (RoleId, FullName, Login, Password) VALUES (2, N'Учебный пользователь 5', N'demo5@example.invalid', N'Demo-UP02-5');
    INSERT dbo.Users (RoleId, FullName, Login, Password) VALUES (2, N'Учебный пользователь 6', N'demo6@example.invalid', N'Demo-UP02-6');
    INSERT dbo.Users (RoleId, FullName, Login, Password) VALUES (3, N'Учебный пользователь 7', N'demo7@example.invalid', N'Demo-UP02-7');
    INSERT dbo.Users (RoleId, FullName, Login, Password) VALUES (3, N'Учебный пользователь 8', N'demo8@example.invalid', N'Demo-UP02-8');
    INSERT dbo.Users (RoleId, FullName, Login, Password) VALUES (3, N'Учебный пользователь 9', N'demo9@example.invalid', N'Demo-UP02-9');
    INSERT dbo.Users (RoleId, FullName, Login, Password) VALUES (3, N'Учебный пользователь 10', N'demo10@example.invalid', N'Demo-UP02-10');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'PMEZMH', N'Цемент', 1, 440, 1, 1, 1, 8, 34, N'Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг', N'PMEZMH.jpg');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'BPV4MM', N'Пленка техническая', 1, 8, 2, 2, 1, 8, 2, N'Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м', N'BPV4MM.jpg');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'JVL42J', N'Пленка техническая', 1, 13, 2, 2, 1, 4, 34, N'Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м', N'JVL42J.jpg');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'F895RB', N'Песок строительный', 1, 102, 3, 3, 1, 6, 7, N'Песок строительный 50 кг', N'F895RB.jpg');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'3XBOTN', N'Керамзит фракция', 1, 110, 4, 4, 1, 5, 21, N'Керамзит фракция 10-20 мм 0,05 куб.м', N'3XBOTN.jpeg');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'3L7RCZ', N'Газобетон', 1, 7400, 5, 5, 2, 2, 20, N'Газобетон ЛСР 100х250х625 мм D400', N'3L7RCZ.jpg');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'S72AM3', N'Пазогребневая плита', 1, 500, 6, 6, 2, 5, 35, N'Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая', N'S72AM3.jpg');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'2G3280', N'Угол наружный', 1, 795, 7, 7, 2, 9, 20, N'Угол наружный Vinylon 3050 мм серо-голубой', N'2G3280.jpg');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'MIO8YV', N'Кирпич', 1, 30, 6, 6, 2, 9, 31, N'Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF', N'MIO8YV.jpg');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'UER2QD', N'Скоба для пазогребневой плиты', 1, 25, 3, 3, 2, 8, 27, N'Скоба для пазогребневой плиты Knauf С1 120х100 мм', N'UER2QD.jpg');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'ZR70B4', N'Кирпич', 1, 16, 8, 8, 2, 3, 0, N'Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'LPDDM4', N'Штукатурка гипсовая', 1, 500, 3, 3, 3, 6, 38, N'Штукатурка гипсовая Knauf Ротбанд 30 кг', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'LQ48MW', N'Штукатурка гипсовая', 1, 462, 9, 9, 3, 6, 33, N'Штукатурка гипсовая Knauf МП-75 машинная 30 кг', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'O43COU', N'Шпаклевка', 1, 750, 6, 6, 3, 1, 16, N'Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'M26EXW', N'Клей для плитки, керамогранита и камня', 1, 340, 3, 3, 3, 8, 0, N'Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'K0YACK', N'Смесь цементно-песчаная', 1, 160, 4, 4, 3, 8, 19, N'Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'ASPXSG', N'Ровнитель', 1, 711, 9, 9, 3, 10, 20, N'Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'ZKQ5FF', N'Лезвие для ножа', 1, 65, 10, 10, 4, 6, 6, N'Лезвие для ножа Hesler 18 мм прямое (10 шт.)', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'4WZEOT', N'Лезвие для ножа', 1, 110, 11, 11, 4, 6, 17, N'Лезвие для ножа Armero 18 мм прямое (10 шт.)', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'4JR1HN', N'Шпатель', 1, 26, 10, 10, 4, 6, 7, N'Шпатель малярный 100 мм с пластиковой ручкой', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'Z3XFSP', N'Нож строительный', 1, 63, 10, 10, 4, 8, 5, N'Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'I6MH89', N'Валик', 1, 326, 12, 12, 4, 12, 3, N'Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'83M5ME', N'Кисть', 1, 122, 11, 11, 4, 9, 26, N'Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'61PGH3', N'Очки защитные', 1, 184, 13, 13, 5, 6, 25, N'Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'GN6ICZ', N'Каска защитная', 1, 154, 14, 14, 5, 15, 8, N'Каска защитная Исток (КАС001О) оранжевая', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'Z3LO0U', N'Очки защитные', 1, 228, 15, 15, 5, 9, 11, N'Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'QHNOKR', N'Маска защитная', 1, 251, 14, 14, 5, 2, 22, N'Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'EQ6RKO', N'Подшлемник', 1, 36, 16, 16, 5, 17, 22, N'Подшлемник для каски одноразовый', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'81F1WG', N'Каска защитная', 1, 1500, 17, 17, 5, 2, 13, N'Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая', NULL);
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'0YGHZ7', N'Очки защитные', 1, 700, 16, 16, 5, 9, 36, N'Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами', NULL);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (1, '20250227', '20250420', 1, 7, 901, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (1, N'PMEZMH', 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (1, N'BPV4MM', 2);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (2, '20240928', '20250421', 11, 8, 902, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (2, N'JVL42J', 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (2, N'F895RB', 1);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (3, '20250321', '20250422', 2, 9, 903, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (3, N'3XBOTN', 10);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (3, N'3L7RCZ', 10);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (4, '20250220', '20250423', 11, 10, 904, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (4, N'S72AM3', 5);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (4, N'2G3280', 4);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (5, '20250317', '20250424', 2, 7, 905, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (5, N'MIO8YV', 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (5, N'UER2QD', 2);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (6, '20250301', '20250425', 15, 8, 906, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (6, N'ZR70B4', 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (6, N'LPDDM4', 1);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (7, '20250228', '20250426', 3, 9, 907, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (7, N'LQ48MW', 10);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (7, N'O43COU', 10);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (8, '20250331', '20250427', 19, 10, 908, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (8, N'M26EXW', 5);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (8, N'K0YACK', 4);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (9, '20250402', '20250428', 5, 9, 909, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (9, N'ASPXSG', 5);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (9, N'ZKQ5FF', 1);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (10, '20250403', '20250429', 19, 10, 910, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (10, N'4WZEOT', 5);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (10, N'4JR1HN', 5);
END;
COMMIT;
GO
