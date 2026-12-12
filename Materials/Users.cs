using System.Collections.Generic;

namespace Materials
{
    public partial class Users
    {
        public int UserId { get; set; }
        public int RoleId { get; set; }
        public string FullName { get; set; }
        public string Login { get; set; }
        public string Password { get; set; }
        public virtual Roles Role { get; set; }
        public virtual ICollection<Orders> Orders { get; set; } = new HashSet<Orders>();
    }
}
