using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Cookbook.Data.Users.Entities
{
    [Table("rola")]
    public class Rola
    {
        [Key]
        [Column("rola_id")]
        public int Id { get; set; }

        [Required]
        [Column("nazwa")]
        [MaxLength(100)]
        public string Nazwa { get; set; } = string.Empty;
    }
}
