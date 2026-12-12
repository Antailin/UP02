using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.Entity;
using System.Data.SqlClient;
using System.Linq;
using System.IO;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media.Imaging;

namespace Materials
{
    internal enum Role { Guest, Administrator, Manager, Client }

    internal static class Core
    {
        public static MaterialsEntities Context => new MaterialsEntities();
        public static Users CurrentUser { get; private set; }
        public static Role CurrentRole => CurrentUser == null ? Role.Guest : (Role)CurrentUser.RoleId;
        public static string UserName => CurrentUser?.FullName ?? "Гость";
        public static bool IsAdministrator => CurrentRole == Role.Administrator;
        public static bool IsStaff => IsAdministrator || CurrentRole == Role.Manager;
        public static string Title => ConfigurationManager.AppSettings["Title"];
        public static int HighlightThreshold => int.Parse(ConfigurationManager.AppSettings["HighlightThreshold"]);
        public static string ImageDirectory => Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "images");

        public static bool Authenticate(string login, string password)
        {
            using (var context = Context)
            {
                CurrentUser = context.Users.AsNoTracking()
                    .Where(user => user.Login == login && user.RoleId >= 1 && user.RoleId <= 3)
                    .ToList()
                    .FirstOrDefault(user => string.Equals(user.Password, password, StringComparison.Ordinal));
                return CurrentUser != null;
            }
        }

        public static void SignOut()
        {
            CurrentUser = null;
        }

        public static List<Product> Products()
        {
            using (var context = Context)
                return context.Products.AsNoTracking().OrderBy(p => p.ProductArticle).Select(p => new Product
                {
                    ProductArticle = p.ProductArticle,
                    ProductName = p.ProductName,
                    UnitId = p.UnitId,
                    SupplierId = p.SupplierId,
                    ManufacturerId = p.ManufacturerId,
                    CategoryId = p.CategoryId,
                    UnitName = p.Unit.UnitName,
                    SupplierName = p.Supplier.SupplierName,
                    ManufacturerName = p.Manufacturer.ManufacturerName,
                    CategoryName = p.Category.CategoryName,
                    Price = p.Price,
                    Discount = p.Discount,
                    StockQuantity = p.StockQuantity,
                    Description = p.Description,
                    Photo = p.Photo
                }).ToList();
        }

        public static List<Lookup> Options(string kind)
        {
            using (var context = Context)
            {
                IQueryable<Lookup> values;
                switch (kind)
                {
                    case "category":
                        values = context.Categories.Select(x => new Lookup { Id = x.CategoryId, Name = x.CategoryName });
                        break;
                    case "supplier":
                        values = context.Suppliers.Select(x => new Lookup { Id = x.SupplierId, Name = x.SupplierName });
                        break;
                    case "manufacturer":
                        values = context.Manufacturers.Select(x => new Lookup { Id = x.ManufacturerId, Name = x.ManufacturerName });
                        break;
                    case "unit":
                        values = context.Units.Select(x => new Lookup { Id = x.UnitId, Name = x.UnitName });
                        break;
                    case "status":
                        values = context.OrderStatuses.Select(x => new Lookup { Id = x.StatusId, Name = x.StatusName });
                        break;
                    case "pickup":
                        values = context.PickupPoints.Select(x => new Lookup { Id = x.PickupPointId, Name = x.Address });
                        break;
                    case "client":
                        values = context.Users.Select(x => new Lookup { Id = x.UserId, Name = x.FullName });
                        break;
                    default:
                        throw new ArgumentException("Неизвестный справочник.", nameof(kind));
                }
                return values.OrderBy(x => x.Name).ToList();
            }
        }

        public static void SaveProduct(Product product, bool isNew)
        {
            RequireAdministrator();
            using (var context = Context)
            using (var transaction = context.Database.BeginTransaction(IsolationLevel.Serializable))
            {
                Products row;
                if (isNew)
                {
                    // Старые артикулы буквенно-цифровые, поэтому следующий номер определяется по числовым артикулам.
                    product.ProductArticle = context.Database.SqlQuery<string>(@"SELECT CONVERT(nvarchar(10),
                        ISNULL(MAX(TRY_CONVERT(int, ProductArticle)), 0) + 1) FROM dbo.Products WITH (UPDLOCK, HOLDLOCK)").Single();
                    row = new Products { ProductArticle = product.ProductArticle };
                    context.Products.Add(row);
                }
                else
                {
                    row = context.Products.Find(product.ProductArticle);
                    if (row == null)
                        throw new InvalidOperationException("Товар уже удалён. Обновите каталог.");
                }

                row.ProductName = product.ProductName;
                row.UnitId = product.UnitId;
                row.Price = product.Price;
                row.SupplierId = product.SupplierId;
                row.ManufacturerId = product.ManufacturerId;
                row.CategoryId = product.CategoryId;
                row.Discount = product.Discount;
                row.StockQuantity = product.StockQuantity;
                row.Description = product.Description;
                row.Photo = product.Photo;
                context.SaveChanges();
                transaction.Commit();
            }
        }

        public static void DeleteProduct(string article)
        {
            RequireAdministrator();
            using (var context = Context)
            using (var transaction = context.Database.BeginTransaction(IsolationLevel.Serializable))
            {
                var product = context.Products.Find(article);
                if (product == null)
                    throw new InvalidOperationException("Товар уже удалён. Обновите каталог.");
                if (context.OrderItems.Any(item => item.ProductArticle == article))
                    throw new InvalidOperationException("Товар входит в заказ. Удаление невозможно.");
                context.Products.Remove(product);
                context.SaveChanges();
                transaction.Commit();
            }
        }

        public static List<Order> Orders()
        {
            if (!IsStaff)
                throw new InvalidOperationException("Заказы доступны менеджеру и администратору.");
            using (var context = Context)
            {
                var orders = context.Orders.AsNoTracking()
                    .Include(o => o.Items)
                    .Include(o => o.Status)
                    .Include(o => o.PickupPoint)
                    .Include(o => o.Client)
                    .OrderBy(o => o.OrderId)
                    .ToList();
                return orders.Select(o => new Order
                {
                    OrderId = o.OrderId,
                    OrderDate = o.OrderDate,
                    DeliveryDate = o.DeliveryDate,
                    PickupPointId = o.PickupPointId,
                    ClientId = o.ClientId,
                    ReceiveCode = o.ReceiveCode,
                    StatusId = o.StatusId,
                    Address = o.PickupPoint.Address,
                    Customer = o.Client.FullName,
                    Status = o.Status.StatusName,
                    Articles = string.Join(", ", o.Items.OrderBy(i => i.ProductArticle)
                        .Select(i => $"{i.ProductArticle} × {i.Quantity}"))
                }).ToList();
            }
        }

        public static List<OrderItem> OrderItems(int orderId)
        {
            RequireAdministrator();
            using (var context = Context)
                return context.OrderItems.AsNoTracking().Where(i => i.OrderId == orderId).OrderBy(i => i.ProductArticle)
                    .Select(i => new OrderItem { ProductArticle = i.ProductArticle, Quantity = i.Quantity }).ToList();
        }

        /// <summary>Сохраняет карточку и состав заказа одной транзакцией.</summary>
        public static void SaveOrder(Order order, IReadOnlyList<OrderItem> items, bool isNew)
        {
            RequireAdministrator();
            using (var context = Context)
            using (var transaction = context.Database.BeginTransaction(IsolationLevel.Serializable))
            {
                Orders row;
                if (isNew)
                {
                    // Блокировка диапазона сохраняется до записи заказа.
                    int nextId = context.Database.SqlQuery<int>(
                        "SELECT ISNULL(MAX(OrderId), 0) + 1 FROM dbo.Orders WITH (UPDLOCK, HOLDLOCK)").Single();
                    row = new Orders { OrderId = nextId };
                    context.Orders.Add(row);
                }
                else
                {
                    row = context.Orders.Include(o => o.Items).SingleOrDefault(o => o.OrderId == order.OrderId);
                    if (row == null)
                        throw new InvalidOperationException("Заказ уже удалён. Обновите список.");
                }
                row.OrderDate = order.OrderDate;
                row.DeliveryDate = order.DeliveryDate;
                row.PickupPointId = order.PickupPointId;
                row.ClientId = order.ClientId;
                row.ReceiveCode = order.ReceiveCode;
                row.StatusId = order.StatusId;

                var requested = items.ToDictionary(i => i.ProductArticle, StringComparer.OrdinalIgnoreCase);
                foreach (var saved in row.Items.ToList())
                {
                    if (requested.TryGetValue(saved.ProductArticle, out var item))
                    {
                        saved.Quantity = item.Quantity;
                        requested.Remove(saved.ProductArticle);
                    }
                    else
                        context.OrderItems.Remove(saved);
                }
                foreach (var item in requested.Values)
                    context.OrderItems.Add(new OrderItems
                    {
                        OrderId = row.OrderId,
                        ProductArticle = item.ProductArticle,
                        Quantity = item.Quantity
                    });
                context.SaveChanges();
                transaction.Commit();
            }
        }

        public static void DeleteOrder(int id)
        {
            RequireAdministrator();
            using (var context = Context)
            using (var transaction = context.Database.BeginTransaction(IsolationLevel.Serializable))
            {
                var order = context.Orders.Include(o => o.Items).SingleOrDefault(o => o.OrderId == id);
                if (order == null)
                    throw new InvalidOperationException("Заказ уже удалён. Обновите список.");
                context.OrderItems.RemoveRange(order.Items.ToList());
                context.Orders.Remove(order);
                context.SaveChanges();
                transaction.Commit();
            }
        }

        private static void RequireAdministrator()
        {
            if (!IsAdministrator)
                throw new InvalidOperationException("Изменять данные может только администратор.");
        }

        internal static void Run(Action task)
        {
            try
            {
                task();
            }
            catch (Exception error)
            {
                ShowError(error);
            }
        }

        internal static void SelectRow(string text)
        {
            MessageBox.Show(text, "Выбор записи", MessageBoxButton.OK, MessageBoxImage.Information);
        }

        internal static void FillLookup(ComboBox box, string kind, int? selected)
        {
            box.ItemsSource = Options(kind);
            box.SelectedValue = selected;
        }

        internal static int Selection(ComboBox box, string name)
        {
            if (!(box.SelectedValue is int id))
                throw new InvalidOperationException($"Выберите значение в поле «{name}».");
            return id;
        }

        internal static int Integer(TextBox box, string name, int min, int max = int.MaxValue)
        {
            if (!int.TryParse(box.Text, out int value) || value < min || value > max)
                throw new InvalidOperationException($"Поле «{name}» должно содержать целое число от {min} до {max}.");
            return value;
        }

        public static BitmapImage LoadImage(string name)
        {
            string path = Path.Combine(ImageDirectory, Path.GetFileName(name) ?? "");
            if (!File.Exists(path))
                path = Path.Combine(ImageDirectory, "picture.png");
            return ReadImage(path);
        }

        public static BitmapImage ReadImage(string path)
        {
            var image = new BitmapImage();
            image.BeginInit();
            image.CacheOption = BitmapCacheOption.OnLoad;
            image.UriSource = new Uri(path);
            image.EndInit();
            image.Freeze();
            return image;
        }

        public static void ShowError(Exception error)
        {
            var cause = error.GetBaseException();
            string message = cause.Message;
            if (cause is SqlException sql)
            {
                if (sql.Number == 2601 || sql.Number == 2627)
                    message = "Запись с таким ключом уже есть. Проверьте артикул или обновите список.";
                else if (sql.Number == 547)
                    message = "Запись связана с другими данными. Проверьте состав заказа и справочники.";
                else if (sql.Number != 50001)
                    message = "Не удалось выполнить запрос к базе. Проверьте подключение к SQL Server.\n\n" + sql.Message;
            }
            MessageBox.Show(message, "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
        }

        public static bool Confirm(string message)
        {
            return MessageBox.Show(message, "Подтверждение", MessageBoxButton.YesNo, MessageBoxImage.Warning,
                MessageBoxResult.No) == MessageBoxResult.Yes;
        }
    }
}
