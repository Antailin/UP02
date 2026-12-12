using System.Collections.Generic;
using System;

namespace Materials
{
    public partial class Orders
    {
        public int OrderId { get; set; }
        public DateTime OrderDate { get; set; }
        public DateTime DeliveryDate { get; set; }
        public int PickupPointId { get; set; }
        public int ClientId { get; set; }
        public int ReceiveCode { get; set; }
        public int StatusId { get; set; }
        public virtual Users Client { get; set; }
        public virtual PickupPoints PickupPoint { get; set; }
        public virtual OrderStatuses Status { get; set; }
        public virtual ICollection<OrderItems> Items { get; set; } = new HashSet<OrderItems>();
    }
}
