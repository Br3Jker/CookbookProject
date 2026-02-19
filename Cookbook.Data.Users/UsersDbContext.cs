using Microsoft.EntityFrameworkCore;
using Cookbook.Data.Users.Entities;

namespace Cookbook.Data.Users
{
    public class UsersDbContext : DbContext
    {
        public DbSet<Uzytkownik> Uzytkownicy { get; set; }
        public DbSet<Rola> Role { get; set; }

        private readonly string _connectionString;

        public UsersDbContext(string connectionString)
        {
            _connectionString = connectionString;
        }

        protected override void OnConfiguring(DbContextOptionsBuilder options)
            => options.UseSqlServer(_connectionString);

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            // Unikalność loginu i emaila
            modelBuilder.Entity<Uzytkownik>()
                .HasIndex(u => u.Login)
                .IsUnique();

            modelBuilder.Entity<Uzytkownik>()
                .HasIndex(u => u.Email)
                .IsUnique();
                
            // Seedowanie ról
            modelBuilder.Entity<Rola>().HasData(
                new Rola { Id = 1, Nazwa = "Admin" },
                new Rola { Id = 2, Nazwa = "User" },
                new Rola { Id = 3, Nazwa = "Guest" }
            );
        }
    }
}