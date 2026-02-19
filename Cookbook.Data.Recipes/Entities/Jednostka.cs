using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Cookbook.Data.Recipes.Entities
{
    [Table("jednostka")]
    public class Jednostka
    {
        [Key]
        [Column("jednostka_id")]
        public int Id { get; set; }

        [Required]
        [Column("skrot")]
        [MaxLength(20)]
        public string Skrot { get; set; } = string.Empty; // np. "kg", "ml"

        [Column("nazwa_pelna")]
        [MaxLength(50)]
        public string? NazwaPelna { get; set; } // np. "kilogram"
    }
}
