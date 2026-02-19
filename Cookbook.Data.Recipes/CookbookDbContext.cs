using Microsoft.EntityFrameworkCore;
using Cookbook.Data.Recipes.Entities;

namespace Cookbook.Data.Recipes
{
    public class RecipesDbContext : DbContext
    {
        private readonly string _connectionString;

        public DbSet<Przepis> Przepisy { get; set; }
        public DbSet<Skladnik> Skladniki { get; set; }
        public DbSet<Kategoria> Kategorie { get; set; }
        public DbSet<Jednostka> Jednostki { get; set; }
        public DbSet<Recenzja> Recenzje { get; set; }
        public DbSet<PrzepisSkladnik> PrzepisSkladniki { get; set; }

        public RecipesDbContext(string connectionString)
        {
            _connectionString = connectionString;
        }

        protected override void OnConfiguring(DbContextOptionsBuilder options)
            => options.UseSqlServer(_connectionString);

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<PrzepisSkladnik>()
                .HasKey(ps => new { ps.PrzepisId, ps.SkladnikId });

            modelBuilder.Entity<PrzepisSkladnik>()
                .HasOne(ps => ps.Przepis)
                .WithMany(p => p.Skladniki)
                .HasForeignKey(ps => ps.PrzepisId);

            modelBuilder.Entity<PrzepisSkladnik>()
                .HasOne(ps => ps.Skladnik)
                .WithMany()
                .HasForeignKey(ps => ps.SkladnikId);

            modelBuilder.Entity<PrzepisSkladnik>()
                .HasOne(ps => ps.Jednostka)
                .WithMany()
                .HasForeignKey(ps => ps.JednostkaId);

            // Seedowanie Kategorii
            modelBuilder.Entity<Kategoria>().HasData(
                new Kategoria { Id = 1, Nazwa = "Mięsne" },
                new Kategoria { Id = 2, Nazwa = "Rybne" },
                new Kategoria { Id = 3, Nazwa = "Kanapki" },
                new Kategoria { Id = 4, Nazwa = "Z grzybów" },
                new Kategoria { Id = 5, Nazwa = "Zupy" },
                new Kategoria { Id = 6, Nazwa = "Wege" },
                new Kategoria { Id = 8, Nazwa = "Desery" }
            );

            // Seedowanie Jednostek
            modelBuilder.Entity<Jednostka>().HasData(
                new Jednostka { Id = 1, Skrot = "szt.", NazwaPelna = "sztuka" },
                new Jednostka { Id = 2, Skrot = "g", NazwaPelna = "gram" },
                new Jednostka { Id = 3, Skrot = "kg", NazwaPelna = "kilogram" },
                new Jednostka { Id = 4, Skrot = "ml", NazwaPelna = "mililitr" },
                new Jednostka { Id = 5, Skrot = "l", NazwaPelna = "litr" },
                new Jednostka { Id = 6, Skrot = "szkl.", NazwaPelna = "szklanka" },
                new Jednostka { Id = 7, Skrot = "łyżka", NazwaPelna = "łyżka stołowa" },
                new Jednostka { Id = 8, Skrot = "łyżeczka", NazwaPelna = "łyżeczka" },
                new Jednostka { Id = 9, Skrot = "opak.", NazwaPelna = "opakowanie" }
            );
        }
    }
}