using System;
using System.Windows.Media.Imaging;

namespace Materials
{
    public class Lookup
    {
        public int Id { get; set; }
        public string Name { get; set; }
    }

    public class Product
    {
        public string ProductArticle { get; set; }
        public string ProductName { get; set; }
        public int UnitId { get; set; }
        public int SupplierId { get; set; }
        public int ManufacturerId { get; set; }
        public int CategoryId { get; set; }
        public string UnitName { get; set; }
        public string SupplierName { get; set; }
        public string ManufacturerName { get; set; }
        public string CategoryName { get; set; }
        public decimal Price { get; set; }
        public int Discount { get; set; }
        public int StockQuantity { get; set; }
        public string Description { get; set; }
        public string Photo { get; set; }
        public bool HasDiscount => Discount > 0;
        public decimal CurrentPrice => decimal.Round(Price * (100 - Discount) / 100, 2, MidpointRounding.AwayFromZero);
        public bool OutOfStock => StockQuantity == 0;
        public bool HighDiscount => Discount > Core.HighlightThreshold;
        public BitmapImage Image => Core.LoadImage(Photo);
    }

    public class Order
    {
        public int OrderId { get; set; }
        public DateTime OrderDate { get; set; }
        public DateTime DeliveryDate { get; set; }
        public int PickupPointId { get; set; }
        public int ClientId { get; set; }
        public int ReceiveCode { get; set; }
        public int StatusId { get; set; }
        public string Address { get; set; }
        public string Status { get; set; }
        public string Customer { get; set; }
        public string Articles { get; set; }
    }

    public class OrderItem
    {
        public string ProductArticle { get; set; }
        public int Quantity { get; set; }
    }
}
