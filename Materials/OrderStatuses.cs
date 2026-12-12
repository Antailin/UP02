using System.Collections.Generic;

namespace Materials
{
    public partial class OrderStatuses
    {
        public int StatusId { get; set; }
        public string StatusName { get; set; }
        public virtual ICollection<Orders> Orders { get; set; } = new HashSet<Orders>();
    }
}
