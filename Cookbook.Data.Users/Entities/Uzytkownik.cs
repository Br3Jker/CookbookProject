using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Cookbook.Data.Users.Entities
{
    [Table("uzytkownik")]
    public class Uzytkownik
    {
        [Key]
        [Column("uzytkownik_id")]
        public Guid Id { get; set; }

        [Required]
        [Column("login")]
        [MaxLength(100)]
        public string Login { get; set; } = string.Empty;

        [Required]
        [Column("email")]
        [MaxLength(200)]
        public string Email { get; set; } = string.Empty;

        [Required]
        [Column("haslo_hash")]
        [MaxLength(500)]
        public string HasloHash { get; set; } = string.Empty;

        [Column("imie")]
        [MaxLength(100)]
        public string? Imie { get; set; }

        [Column("nazwisko")]
        [MaxLength(100)]
        public string? Nazwisko { get; set; }

        [Column("rola_id")]
        public int RolaId { get; set; }

        [ForeignKey("RolaId")]
        public Rola? Rola { get; set; }

        [Column("data_rejestracji")]
        public DateTime DataRejestracji { get; set; } = DateTime.Now;

        [Column("aktywny")]
        public bool Aktywny { get; set; } = true;
    }
}
