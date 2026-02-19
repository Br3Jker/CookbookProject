using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;
using Cookbook.Data.Recipes.Entities;

namespace Cookbook.Data.Recipes
{
    public static class DataSeeder
    {
        public static void SeedRecipes(RecipesDbContext context)
        {
            context.Database.EnsureCreated();

            // 1. Sprawdź czy są składniki (Base ingredients if needed, though we prioritize JSON)
            if (!context.Skladniki.Any())
            {
                var baseIngredients = new List<string> 
                { 
                    "Sól", "Pieprz", "Cukier", "Mąka pszenna", "Woda", "Mleko", "Jajka", 
                    "Masło", "Olej", "Cebula", "Czosnek", "Pomidory", "Ziemniaki", 
                    "Kurczak", "Wołowina", "Ryż", "Makaron", "Ser żółty", "Śmietana"
                };

                foreach (var name in baseIngredients)
                {
                    context.Skladniki.Add(new Skladnik { Nazwa = name });
                }
                context.SaveChanges();
            }

            string jsonPath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "przepisy.json");

            if (File.Exists(jsonPath))
            {
                try
                {
                    SeedFromJson(context, jsonPath);
                }
                catch (Exception ex)
                {
                    // Fallback or just log
                    Console.WriteLine($"Error seeding from JSON: {ex.Message}");
                }
            }
            else
            {
                // Fallback to random data if JSON is missing and DB is empty
                if (!context.Przepisy.Any())
                {
                    SeedRandomData(context);
                }
            }
        }

        private static void SeedFromJson(RecipesDbContext context, string filePath)
        {
            var jsonString = File.ReadAllText(filePath);
            var recipesDto = JsonSerializer.Deserialize<List<RecipeDto>>(jsonString);

            if (recipesDto == null || !recipesDto.Any()) return;

            var categories = context.Kategorie.ToList();
            var units = context.Jednostki.ToList();
            
            // To avoid too many DB calls, load ingredients to memory or check one by one.
            // Ingredients list can be large, so checking one by one with local cache is safer.
            var existingIngredients = context.Skladniki.ToList(); 

            foreach (var dto in recipesDto)
            {
                // Check if recipe already exists (by Title)
                if (context.Przepisy.Any(p => p.Tytul == dto.Tytul)) continue;

                var category = categories.FirstOrDefault(c => c.Nazwa.Equals(dto.Kategoria, StringComparison.OrdinalIgnoreCase));
                // If category is null, we could default to "Inne" or just skip/warn. 
                // We'll try to find "Inne" or first category if not matched.
                if (category == null) category = categories.FirstOrDefault();

                var recipe = new Przepis
                {
                    Id = Guid.NewGuid(),
                    Tytul = dto.Tytul,
                    Opis = dto.Opis,
                    SposobPrzygotowania = dto.SposobPrzygotowania,
                    KategoriaId = category?.Id,
                    ImagePath = string.IsNullOrWhiteSpace(dto.ZdjecieNazwaPliku) 
                        ? "assets/images/placeholder.png"
                        : (dto.ZdjecieNazwaPliku.StartsWith("http") ? dto.ZdjecieNazwaPliku : $"assets/images/{dto.ZdjecieNazwaPliku}"),
                    DataUtworzenia = DateTime.Now
                };

                foreach (var ingDto in dto.Skladniki)
                {
                    // Find or Create Ingredient
                    var ingredient = existingIngredients.FirstOrDefault(i => i.Nazwa.Equals(ingDto.Nazwa, StringComparison.OrdinalIgnoreCase));
                    if (ingredient == null)
                    {
                        ingredient = new Skladnik { Nazwa = ingDto.Nazwa };
                        context.Skladniki.Add(ingredient);
                        context.SaveChanges(); // Save to get ID
                        existingIngredients.Add(ingredient);
                    }

                    // Find Unit
                    var unit = units.FirstOrDefault(u => u.Skrot.Equals(ingDto.Jednostka, StringComparison.OrdinalIgnoreCase) || 
                                                         (u.NazwaPelna != null && u.NazwaPelna.Equals(ingDto.Jednostka, StringComparison.OrdinalIgnoreCase)));
                    
                    if (unit == null)
                    {
                        // Fallback: Default to 'szt.' or first available
                        unit = units.FirstOrDefault(u => u.Skrot == "szt.") ?? units.First();
                    }

                    recipe.Skladniki.Add(new PrzepisSkladnik
                    {
                        SkladnikId = ingredient.Id,
                        JednostkaId = unit.Id,
                        Ilosc = ingDto.Ilosc
                    });
                }

                context.Przepisy.Add(recipe);
            }
            context.SaveChanges();
        }

        private static void SeedRandomData(RecipesDbContext context)
        {
            var categories = context.Kategorie.ToList();
            var ingredients = context.Skladniki.ToList();
            var units = context.Jednostki.ToList();
            var rand = new Random();

            foreach (var category in categories)
            {
                for (int i = 1; i <= 5; i++)
                {
                    var recipe = new Przepis
                    {
                        Id = Guid.NewGuid(),
                        Tytul = GenerateTitle(category.Nazwa, i),
                        Opis = $"Smaczny przepis na {category.Nazwa} - wariant {i}.",
                        SposobPrzygotowania = $"1. Przygotuj składniki.\n2. Wymieszaj wszystko.\n3. Gotuj przez {rand.Next(10, 60)} minut.",
                        KategoriaId = category.Id,
                        DataUtworzenia = DateTime.Now,
                        ImagePath = GetPlaceholderImage(category.Nazwa)
                    };

                    // Add some random ingredients
                    var usedIngredients = new HashSet<int>();
                    for (int j = 0; j < 3; j++)
                    {
                        var ingredient = ingredients[rand.Next(ingredients.Count)];
                        if (usedIngredients.Contains(ingredient.Id)) continue;
                        usedIngredients.Add(ingredient.Id);

                        var unit = units[rand.Next(units.Count)];
                        recipe.Skladniki.Add(new PrzepisSkladnik
                        {
                            SkladnikId = ingredient.Id,
                            JednostkaId = unit.Id,
                            Ilosc = rand.Next(1, 10)
                        });
                    }

                    context.Przepisy.Add(recipe);
                }
            }
            context.SaveChanges();
        }

        private static string GenerateTitle(string categoryName, int index)
        {
            return $"{categoryName} Przepis {index}";
        }

        private static string GetPlaceholderImage(string categoryName)
        {
            return "/assets/images/placeholder.png";
        }

        public class RecipeDto
        {
            public string Tytul { get; set; } = string.Empty;
            public string Opis { get; set; } = string.Empty;
            public string SposobPrzygotowania { get; set; } = string.Empty;
            public string Kategoria { get; set; } = string.Empty;
            public string ZdjecieNazwaPliku { get; set; } = string.Empty;
            public List<SkladnikDto> Skladniki { get; set; } = new List<SkladnikDto>();
        }

        public class SkladnikDto
        {
            public string Nazwa { get; set; } = string.Empty;
            public double Ilosc { get; set; }
            public string Jednostka { get; set; } = string.Empty;
        }
    }
}