using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Cookbook.Data.Recipes.Entities
{
    [Table("przepis_skladnik")]
    public class PrzepisSkladnik
    {
        [Column("przepis_id")]
        public Guid PrzepisId { get; set; }
        
        [ForeignKey("PrzepisId")]
        public Przepis? Przepis { get; set; }

        [Column("skladnik_id")]
        public int SkladnikId { get; set; }

        [ForeignKey("SkladnikId")]
        public Skladnik? Skladnik { get; set; }

        [Column("jednostka_id")]
        public int JednostkaId { get; set; }

        [ForeignKey("JednostkaId")]
        public Jednostka? Jednostka { get; set; }

        [Column("ilosc")]
        public double Ilosc { get; set; } // Zmieniono string na double
    }
}