using System.Collections.Generic;

namespace Materials
{
    public partial class PickupPoints
    {
        public int PickupPointId { get; set; }
        public string Address { get; set; }
        public virtual ICollection<Orders> Orders { get; set; } = new HashSet<Orders>();
    }
}
