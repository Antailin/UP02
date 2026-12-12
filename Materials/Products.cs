using System.Collections.Generic;

namespace Materials
{
    public partial class Products
    {
        public string ProductArticle { get; set; }
        public string ProductName { get; set; }
        public int UnitId { get; set; }
        public decimal Price { get; set; }
        public int SupplierId { get; set; }
        public int ManufacturerId { get; set; }
        public int CategoryId { get; set; }
        public int Discount { get; set; }
        public int StockQuantity { get; set; }
        public string Description { get; set; }
        public string Photo { get; set; }
        public virtual Categories Category { get; set; }
        public virtual Manufacturers Manufacturer { get; set; }
        public virtual Suppliers Supplier { get; set; }
        public virtual Units Unit { get; set; }
        public virtual ICollection<OrderItems> Items { get; set; } = new HashSet<OrderItems>();
    }
}
