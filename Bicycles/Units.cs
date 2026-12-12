using System.Collections.Generic;

namespace Bicycles
{
    public partial class Units
    {
        public int UnitId { get; set; }
        public string UnitName { get; set; }
        public virtual ICollection<Products> Products { get; set; } = new HashSet<Products>();
    }
}
