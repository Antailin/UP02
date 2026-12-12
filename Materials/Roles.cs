using System.Collections.Generic;

namespace Materials
{
    public partial class Roles
    {
        public int RoleId { get; set; }
        public string RoleName { get; set; }
        public virtual ICollection<Users> Users { get; set; } = new HashSet<Users>();
    }
}
