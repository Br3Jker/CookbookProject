using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Cookbook.Data.Recipes.Entities
{
    [Table("przepis")]
    public class Przepis
    {
        [Key]
        [Column("przepis_id")]
        public Guid Id { get; set; }

        [Column("uzytkownik_id")]
        public Guid UzytkownikId { get; set; }

        [Required]
        [Column("tytul")]
        [MaxLength(200)]
        public string Tytul { get; set; } = string.Empty;

        [Column("opis")]
        public string? Opis { get; set; } // Krótki opis (zajawka)

        [Column("sposob_przygotowania")]
        public string SposobPrzygotowania { get; set; } = string.Empty; // Nowe pole: Długi opis wykonania

        [Column("kategoria_id")]
        public int? KategoriaId { get; set; }

        [ForeignKey("KategoriaId")]
        public Kategoria? Kategoria { get; set; }

        [Column("data_utworzenia")]
        public DateTime DataUtworzenia { get; set; } = DateTime.Now;
        
        [Column("image_path")] 
        public string? ImagePath { get; set; }

        // Relacje
        public List<PrzepisSkladnik> Skladniki { get; set; } = new List<PrzepisSkladnik>();
        public List<Recenzja> Recenzje { get; set; } = new List<Recenzja>();
        // Kroki usunięte
    }
}