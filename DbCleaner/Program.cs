using System;
using Cookbook.Data.Recipes;
using Cookbook.Data.Recipes.Entities;

Console.WriteLine("Cleaning and reseeding database...");

string connectionString = "Server=.;Database=CookbookDB;Trusted_Connection=True;TrustServerCertificate=True;";
using (var context = new RecipesDbContext(connectionString))
{
    Console.WriteLine("Deleting database...");
    context.Database.EnsureDeleted();
    
    Console.WriteLine("Creating database...");
    context.Database.EnsureCreated();
    
    Console.WriteLine("Seeding recipes...");
    DataSeeder.SeedRecipes(context);
    
    // Seed sample reviews
    if (context.Przepisy.Any())
    {
        var recipe = context.Przepisy.First();
        context.Recenzje.Add(new Recenzja 
        { 
            PrzepisId = recipe.Id, 
            AutorNazwa = "Smakosz", 
            Ocena = 5, 
            Tresc = "Pyszne danie! Polecam każdemu.", 
            DataDodania = DateTime.Now.AddDays(-1) 
        });
        context.SaveChanges();
    }
}

Console.WriteLine("Database reset complete.");
