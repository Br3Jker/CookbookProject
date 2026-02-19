using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Cookbook.Data.Recipes.Entities
{
    [Table("kategoria")]
    public class Kategoria
    {
        [Key]
        [Column("kategoria_id")]
        public int Id { get; set; }

        [Required]
        [Column("nazwa")]
        [MaxLength(100)]
        public string Nazwa { get; set; } = string.Empty;
    }
}
