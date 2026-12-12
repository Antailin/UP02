using System.Collections.Generic;

namespace Toys
{
    public partial class Suppliers
    {
        public int SupplierId { get; set; }
        public string SupplierName { get; set; }
        public virtual ICollection<Products> Products { get; set; } = new HashSet<Products>();
    }
}
