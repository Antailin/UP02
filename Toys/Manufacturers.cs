using System.Collections.Generic;

namespace Toys
{
    public partial class Manufacturers
    {
        public int ManufacturerId { get; set; }
        public string ManufacturerName { get; set; }
        public virtual ICollection<Products> Products { get; set; } = new HashSet<Products>();
    }
}
