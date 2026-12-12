
namespace Materials
{
    public partial class OrderItems
    {
        public int OrderId { get; set; }
        public string ProductArticle { get; set; }
        public int Quantity { get; set; }
        public virtual Orders Order { get; set; }
        public virtual Products Product { get; set; }
    }
}
