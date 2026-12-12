USE master;
GO
IF DB_ID(N'Bicycles') IS NULL EXEC(N'CREATE DATABASE [Bicycles]');
GO
USE [Bicycles];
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
    INSERT dbo.Suppliers (SupplierName) VALUES (N'ВелоСтрана');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'ЯндексМаркет');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Скилс');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'ПерспективаГрупп');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'kari');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Slash');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Shimano');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Skill bike');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'NEXT');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Aero');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Fizard');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'kari');
    INSERT dbo.Categories (CategoryName) VALUES (N'Велосипед взрослый горный');
    INSERT dbo.Categories (CategoryName) VALUES (N'Велосипед городской подростковый');
    INSERT dbo.Categories (CategoryName) VALUES (N'Велосипед городской взрослый');
    INSERT dbo.Categories (CategoryName) VALUES (N'Велосипед детский горный');
    INSERT dbo.Categories (CategoryName) VALUES (N'Велосипед детский городской');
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
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'А112Т4', N'Велосипед взрослый горный Slash Stream 27.5 колеса (2025) 17" Черный (162-172 см)', 1, 19775, 1, 1, 1, 30, 15, N'Горный велосипед Slash Stream 27.5 (2025) – легкий и надежный компаньон для поездок по пересеченной местности. Мощные шатуны интенсивно передают усилия мышц на вал каретки.', N'1.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'G843H5', N'Велосипед взрослый горный Slash Stream 27.5 колеса (2025) 19" Синий (172-182 см)', 1, 19791, 1, 1, 1, 30, 9, N'В комплектацию включены дисковые механические тормоза RPT DSC-310. Особый упор разработчики рамы данной модели сделали на увеличение прочности мест наибольшей нагрузки.', N'2.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'D325D4', N'Велосипед городской подростковый серый', 1, 9919, 2, 2, 2, 5, 12, N'Городской подростковый велосипед - идеальный выбор для активного образа жизни!
Откройте для себя комфорт и свободу передвижения с нашим стильным городским велосипедом.', N'3.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'S432T5', N'Велосипед Skill Bike 3051, городской, 21 скорость, сталь, 29" колеса, черно-красный', 1, 16442, 3, 3, 3, 15, 15, N'SKILL BIKE модель 3051 - горный велосипед на спицах, обеспечивающий уверенную и комфортную езду как по городским улицам, так и по горной местности.', N'4.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'F325D4', N'Велосипед Skillbike 3052, горный, складной, рама 17 дюймов, колеса 26 дюймов, 21 скорость', 1, 17985, 3, 3, 1, 18, 50, N'SKILL BIKE модель 3052 - велосипед складной, предназначен для тех, кто ценит комфорт, стиль и максимальную мобильность. Горный велосипед легко помещается в багажник и идеально подходит для активных поездок в городской суете.', N'5.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'G432G6', N'Велосипед Skill Bike 3053, горный, двухподвесный, рама 17 дюймов, колеса 26 дюймов, 21 скорость', 1, 17621, 3, 3, 1, 20, 0, N'SKILL BIKE модель 3053 - горный велосипед на литых дисках, имеет амортизаторы как на переднем, так и на заднем колесе.', N'6.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'H542F5', N'Велосипед MILANO M300, горный, для взрослых, 26", 7 скоростей', 1, 13509, 4, 4, 1, 4, 5, N'Горный велосипед MILANO M300 с диаметром колес 26 дюйма подойдет для подростков и взрослых, без усилий позволит преодолевать любые непроходимые каменистые поверхности и зоны бездорожья.', N'7.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'C346F5', N'Горный велосипед скоростной, колёса 24", рама - 14", черно-красный', 1, 15212, 4, 5, 4, 5, 4, N'Горный велосипед – это надежный и стильный выбор для любителей активного отдыха. Удобное седло из искусственной кожи и наличие подножки добавляют удобства во время поездок.', N'8.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'F256G6', N'26" Велосипед Fizard, 15" алюминий, дисковые тормоза, 21 скорость, серый', 1, 15126, 4, 6, 4, 25, 3, N'Горный велосипед Fizard — надёжный универсальный маунтинбайк для города и бездорожья.', N'9.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'J532V5', N'Велосипед двухколесный детский 14 дюймов, со светящимися колесами, черный', 1, 6417, 5, 7, 5, 8, 6, N'Велосипед двухколесный детский 14 дюймов от Kari - это надежный и безопасный транспорт для вашего ребенка.', NULL);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (1, '20230227', '20230420', 1, 10, 901, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (1, N'А112Т4', 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (1, N'G843H5', 2);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (2, '20220928', '20230421', 11, 1, 902, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (2, N'G843H5', 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (2, N'А112Т4', 1);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (3, '20230321', '20230422', 2, 2, 903, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (3, N'D325D4', 10);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (3, N'S432T5', 10);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (4, '20230220', '20230423', 11, 3, 904, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (4, N'F325D4', 5);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (4, N'D325D4', 4);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (5, '20230317', '20230424', 2, 10, 905, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (5, N'G432G6', 20);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (5, N'H542F5', 20);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (6, '20230301', '20230425', 15, 1, 906, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (6, N'А112Т4', 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (6, N'G843H5', 2);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (7, '20230228', '20230426', 3, 2, 907, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (7, N'C346F5', 3);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (7, N'F256G6', 3);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (8, '20230331', '20230427', 19, 3, 908, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (8, N'F325D4', 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (8, N'G432G6', 1);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (9, '20230402', '20230428', 5, 10, 909, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (9, N'J532V5', 5);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (9, N'F256G6', 1);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (10, '20230403', '20230429', 19, 10, 910, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (10, N'F256G6', 5);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (10, N'J532V5', 5);
END;
COMMIT;
GO
