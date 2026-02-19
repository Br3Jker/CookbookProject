using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Cookbook.Data.Recipes.Entities
{
    [Table("recenzja")]
    public class Recenzja
    {
        [Key]
        [Column("recenzja_id")]
        public Guid Id { get; set; }

        [Column("przepis_id")]
        public Guid PrzepisId { get; set; }

        [Column("uzytkownik_nazwa")]
        public string AutorNazwa { get; set; } = string.Empty;

        [Column("tresc")]
        public string Tresc { get; set; } = string.Empty;

        [Column("ocena")]
        public int Ocena { get; set; } // 1-5

        [Column("data_dodania")]
        public DateTime DataDodania { get; set; } = DateTime.Now;

        [ForeignKey("PrzepisId")]
        public Przepis? Przepis { get; set; }
    }
}
