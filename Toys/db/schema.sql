USE master;
GO
IF DB_ID(N'MirIgrushek') IS NULL EXEC(N'CREATE DATABASE [MirIgrushek]');
GO
USE [MirIgrushek];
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
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Pikeshop');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Playbig');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Knauf');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'CHILITOY');
    INSERT dbo.Suppliers (SupplierName) VALUES (N'Vinylon');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'ABSпластик');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'BambiniFelici');
    INSERT dbo.Manufacturers (ManufacturerName) VALUES (N'Junion');
    INSERT dbo.Categories (CategoryName) VALUES (N'Игровой набор');
    INSERT dbo.Categories (CategoryName) VALUES (N'Конструктор');
    INSERT dbo.Categories (CategoryName) VALUES (N'Детский музыкальный инструмент');
    INSERT dbo.Categories (CategoryName) VALUES (N'Машинка');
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
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'PMEZMH', N'Детский игровой набор машинок Щенячий патруль / Dogs mini . 9 героев + 9 инерфионных машинок', 1, 1414, 1, 1, 1, 22, 50, N'Детский набор машинок с героями мультсериала «Щенячий патруль» подойдет как для мальчиков, так и для девочек. В детский набор входит 9 фигурок щенков спасателей.', N'1.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'BPV4MM', N'Конструктор Гарри Поттер Сова Букля 630 деталей совместим с lego harry potter, лего совместимый)', 1, 771, 2, 1, 2, 15, 26, N'Коллекционная модель Букля состоит из множества потрясающих элементов, а также специального механизма внутри. С его помощью можно плавно поднимать-опускать крылья птицы.', N'2.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'JVL42J', N'Музыкальные инструменты для детей, ксилофон, барабаны, развивающие игрушки, игрушки для детей', 1, 2750, 2, 2, 3, 15, 0, N'Откройте мир музыки для вашего ребенка с этой уникальной игрушкой! Это многофункциональное музыкальное чудо объединяет в себе всё, что нужно для творческого развития.', N'3.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'F895RB', N'Машинка игрушка диско шар светящаяся музыкальная', 1, 368, 3, 1, 4, 6, 7, N'Светящаяся музыкальная машина с диско шаром переливается разными цветами, играет ритмичные мелодии, объезжает препятствия и крутится, поэтому с ней точно не будет скучно.', N'4.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'3XBOTN', N'Игровой набор Hot Wheels Action Loop Cyclone Challenge Track, с машинкой и удобным хранением, HTK16', 1, 3426, 3, 2, 1, 10, 21, N'Игровой набор Hot Wheels Action Loop Cyclone Challenge Track - это уникальная игра, которая позволит вам испытать себя и своих друзей в скорости и ловкости. Этот набор состоит из металлической дорожки с циклоном, которая создает потрясающий эффект и добавляет дополнительную сложность в игру.', N'5.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'3L7RCZ', N'Игровой набор с деревянными машинками Стройплощадка Кран-Паркс, Junion', 1, 7400, 3, 3, 1, 15, 0, N'Игровой набор «Стройплощадка Кран-Паркс Junion» — это большая игрушечная парковка с деревянными машинками и настоящим подъёмным краном, придуманная в Яндексе настоящими родителями.', N'6.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'S72AM3', N'Синтезатор детский с микрофоном 61 клавиша', 1, 1749, 4, 3, 3, 10, 35, N'Откройте для ребенка дверь в мир музыки с детским синтезатором! Этот компактный инструмент с микрофоном станет верным другом для юных музыкантов, помогая им развивать творческий потенциал и получать удовольствие от игры.', N'7.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'2G3280', N'Деревянный игровой набор JUNION Стройплощадка "Кран-Паркс" с подъёмным, строительным краном и машинками, 18 предметов, подвижные элементы', 1, 1624, 5, 3, 1, 9, 20, N'Игровой набор «Стройплощадка Кран-Паркс Junion» — это большая игрушечная парковка с деревянными машинками и настоящим подъёмным краном, придуманная в Яндексе настоящими родителями.', N'8.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'MIO8YV', N'Музыкальная игрушка интерактивная Пульт, детский прорезыватель для малышей', 1, 305, 5, 2, 3, 9, 31, N'Музыкальная игрушка интерактивная Пульт, детский прорезыватель для малышей', N'9.JPG');
    INSERT dbo.Products (ProductArticle, ProductName, UnitId, Price, SupplierId, ManufacturerId, CategoryId, Discount, StockQuantity, Description, Photo) VALUES (N'UER2QD', N'Большой набор опытов и экспериментов для детей 14 в 1', 1, 2506, 5, 2, 1, 8, 27, N'Большой набор опытов и экспериментов для детей 14 в 1', N'10.JPG');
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
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (6, N'PMEZMH', 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (6, N'BPV4MM', 2);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (7, '20250228', '20250426', 3, 9, 907, 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (7, N'JVL42J', 1);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (7, N'F895RB', 1);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (8, '20250331', '20250427', 19, 10, 908, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (8, N'3XBOTN', 10);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (8, N'3L7RCZ', 10);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (9, '20250402', '20250428', 5, 9, 909, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (9, N'S72AM3', 5);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (9, N'2G3280', 4);
    INSERT dbo.Orders (OrderId, OrderDate, DeliveryDate, PickupPointId, ClientId, ReceiveCode, StatusId) VALUES (10, '20250403', '20250429', 19, 10, 910, 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (10, N'MIO8YV', 2);
    INSERT dbo.OrderItems (OrderId, ProductArticle, Quantity) VALUES (10, N'UER2QD', 2);
END;
COMMIT;
GO
