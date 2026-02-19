using System;
using System.Collections.Generic;
using System.Linq;
using Microsoft.EntityFrameworkCore;
using Cookbook.Data.Recipes.Entities;

namespace Cookbook.Data.Recipes
{
    /// <summary>
    /// Repozytorium odpowiedzialne za komunikację z bazą danych SQL Server.
    /// To tutaj "tłumaczymy" prośby aplikacji (np. "daj przepisy") na język bazy danych (Entity Framework).
    /// </summary>
    public class SqlServerRecipeRepository : IRecipeRepository
    {
        private readonly RecipesDbContext _context;

        public SqlServerRecipeRepository(RecipesDbContext context)
        {
            _context = context;
            
            // Upewniamy się, że baza istnieje i ma dane startowe.
            _context.Database.EnsureCreated();
            DataSeeder.SeedRecipes(_context);
        }

        /// <summary>
        /// Pobiera wszystkie przepisy z bazy danych.
        /// </summary>
        public List<Recipe> GetAll()
        {
            // Pobieramy surowe dane z bazy (Entities).
            // Używamy .Include, aby "zachłannie" (eagerly) załadować powiązane tabele:
            // - Kategorię
            // - Składniki (i ich nazwy w tabeli Skladnik oraz Jednostki)
            // - Recenzje
            var entities = _context.Przepisy
                .Include(p => p.Kategoria)
                .Include(p => p.Skladniki)
                    .ThenInclude(ps => ps.Skladnik)
                .Include(p => p.Skladniki)
                    .ThenInclude(ps => ps.Jednostka)
                .Include(p => p.Recenzje)
                .ToList(); // Wykonanie zapytania SQL i pobranie wyników do pamięci RAM

            // Zamieniamy encje bazodanowe na modele aplikacji (Mapowanie)
            return entities.Select(MapToModel).ToList();
        }

        /// <summary>
        /// Pobiera jeden konkretny przepis po jego ID.
        /// </summary>
        public Recipe? GetById(string id)
        {
            if (!Guid.TryParse(id, out var guid)) return null;

            // Szukamy przepisu o podanym ID.
            // Również musimy użyć .Include, w przeciwnym razie listy składników/opinii byłyby puste!
            var entity = _context.Przepisy
                .Include(p => p.Kategoria)
                .Include(p => p.Skladniki)
                    .ThenInclude(ps => ps.Skladnik)
                .Include(p => p.Skladniki)
                    .ThenInclude(ps => ps.Jednostka)
                .Include(p => p.Recenzje)
                .FirstOrDefault(p => p.Id == guid);

            return entity == null ? null : MapToModel(entity);
        }

        /// <summary>
        /// Dodaje nowy przepis do bazy danych.
        /// </summary>
        public void Add(Recipe recipe)
        {
            // Znajdujemy kategorię w bazie (np. "Zupy"). Jeśli nie ma - przypisujemy "Inne".
            var category = _context.Kategorie.FirstOrDefault(k => k.Nazwa == recipe.Category)
                           ?? _context.Kategorie.FirstOrDefault(k => k.Nazwa == "Inne");
            
            // Tworzymy nową encję przepisu
            var entity = new Przepis
            {
                Id = Guid.NewGuid(),
                Tytul = recipe.Title,
                Opis = recipe.Description,
                SposobPrzygotowania = recipe.Instructions,
                KategoriaId = category?.Id,
                ImagePath = recipe.ImagePath,
                DataUtworzenia = DateTime.Now
            };

            // Przetwarzanie składników
            foreach (var ing in recipe.Ingredients)
            {
                var cleanName = ing.Name.Trim();
                if (string.IsNullOrWhiteSpace(cleanName)) continue;

                // Sprawdzamy, czy taki składnik (np. "Mąka") jest już w słowniku składników
                var skladnik = _context.Skladniki.FirstOrDefault(s => s.Nazwa == cleanName);
                if (skladnik == null)
                {
                    // Jeśli nie ma - dodajemy go do słownika
                    skladnik = new Skladnik { Nazwa = cleanName };
                    _context.Skladniki.Add(skladnik);
                    _context.SaveChanges(); // Zapisujemy, żeby dostał ID
                }

                // Szukamy jednostki (np. "kg"). Domyślnie bierzemy pierwszą z brzegu, jak nie znajdzie.
                var unit = _context.Jednostki.FirstOrDefault(u => u.Skrot == ing.Unit || u.NazwaPelna == ing.Unit) 
                           ?? _context.Jednostki.First();

                // Łączymy przepis ze składnikiem (Tabela łącząca PrzepisSkladnik)
                entity.Skladniki.Add(new PrzepisSkladnik
                {
                    PrzepisId = entity.Id,
                    SkladnikId = skladnik.Id,
                    JednostkaId = unit.Id,
                    Ilosc = ing.Amount
                });
            }

            _context.Przepisy.Add(entity);
            _context.SaveChanges(); // Zatwierdzenie transakcji
        }

        /// <summary>
        /// Aktualizuje istniejący przepis.
        /// </summary>
        public void Update(Recipe recipe)
        {
            if (!Guid.TryParse(recipe.Id, out var guid)) return;

            // Pobieramy przepis z bazy, żeby go edytować
            var entity = _context.Przepisy
                .Include(p => p.Skladniki)
                .FirstOrDefault(p => p.Id == guid);

            if (entity != null)
            {
                // Aktualizujemy proste pola
                entity.Tytul = recipe.Title;
                entity.Opis = recipe.Description;
                entity.SposobPrzygotowania = recipe.Instructions;
                entity.ImagePath = recipe.ImagePath;

                var category = _context.Kategorie.FirstOrDefault(k => k.Nazwa == recipe.Category);
                if (category != null) entity.KategoriaId = category.Id;

                // Aktualizacja składników jest trudniejsza: 
                // Najprościej usunąć stare powiązania i dodać nowe.
                _context.PrzepisSkladniki.RemoveRange(entity.Skladniki);
                
                foreach (var ing in recipe.Ingredients)
                {
                     var cleanName = ing.Name.Trim();
                     if (string.IsNullOrWhiteSpace(cleanName)) continue;

                     var skladnik = _context.Skladniki.FirstOrDefault(s => s.Nazwa == cleanName);
                     if (skladnik == null)
                     {
                         skladnik = new Skladnik { Nazwa = cleanName };
                         _context.Skladniki.Add(skladnik);
                         _context.SaveChanges();
                     }

                     var unit = _context.Jednostki.FirstOrDefault(u => u.Skrot == ing.Unit || u.NazwaPelna == ing.Unit) 
                                ?? _context.Jednostki.First();

                     _context.PrzepisSkladniki.Add(new PrzepisSkladnik
                     {
                         PrzepisId = entity.Id,
                         SkladnikId = skladnik.Id,
                         JednostkaId = unit.Id,
                         Ilosc = ing.Amount
                     });
                }

                _context.SaveChanges();
            }
        }

        /// <summary>
        /// Usuwa przepis z bazy.
        /// </summary>
        public void Delete(string id)
        {
             if (!Guid.TryParse(id, out var guid)) return;

            var entity = _context.Przepisy.FirstOrDefault(r => r.Id == guid);
            if (entity != null)
            {
                // Najpierw usuwamy składniki z tabeli łączącej (choć baza może to zrobić sama przez CASCADE DELETE)
                var skladniki = _context.PrzepisSkladniki.Where(ps => ps.PrzepisId == guid);
                _context.PrzepisSkladniki.RemoveRange(skladniki);

                _context.Przepisy.Remove(entity);
                _context.SaveChanges();
            }
        }

        /// <summary>
        /// Dodaje nową recenzję do przepisu.
        /// </summary>
        public void AddReview(string recipeId, Review review)
        {
            if (!Guid.TryParse(recipeId, out var guid)) return;

            var entity = new Recenzja
            {
                PrzepisId = guid,
                AutorNazwa = review.Author,
                Tresc = review.Content,
                Ocena = review.Rating,
                DataDodania = review.Date
            };

            _context.Recenzje.Add(entity);
            _context.SaveChanges();
        }

        public List<string> GetUnits()
        {
            return _context.Jednostki.Select(u => u.Skrot).Distinct().ToList();
        }

        /// <summary>
        /// Metoda pomocnicza: Mapuje (przepisuje) dane z obiektu bazodanowego (Entity) 
        /// na obiekt używany w aplikacji (Model/DTO).
        /// </summary>
        private Recipe MapToModel(Przepis entity)
        {
            // Mapowanie składników
            var ingredientsList = entity.Skladniki.Select(ps => 
                new RecipeIngredient 
                { 
                    Amount = ps.Ilosc, 
                    Unit = ps.Jednostka?.Skrot ?? "szt.", 
                    Name = ps.Skladnik?.Nazwa ?? "" 
                }).ToList();
            
            // Logika naprawiania ścieżki do obrazka (zamiana względnej na bezwzględną)
            string? resolvedImagePath = entity.ImagePath;
            if (!string.IsNullOrEmpty(resolvedImagePath) && !resolvedImagePath.StartsWith("http") && !resolvedImagePath.StartsWith("pack://"))
            {
                string baseDir = AppDomain.CurrentDomain.BaseDirectory;
                string absolutePath = System.IO.Path.Combine(baseDir, resolvedImagePath);
                
                if (System.IO.File.Exists(absolutePath))
                {
                    resolvedImagePath = absolutePath;
                }
                else
                {
                    resolvedImagePath = System.IO.Path.Combine(baseDir, "assets/images/placeholder.png");
                }
            }

            // Zwracamy gotowy obiekt Recipe
            return new Recipe
            {
                Id = entity.Id.ToString(),
                Title = entity.Tytul,
                Description = entity.Opis ?? "",
                Category = entity.Kategoria?.Nazwa ?? "Inne",
                ImagePath = resolvedImagePath,
                Ingredients = ingredientsList,
                Instructions = entity.SposobPrzygotowania,
                // Mapowanie recenzji
                Reviews = entity.Recenzje.Select(r => new Review 
                {
                    Author = r.AutorNazwa,
                    Content = r.Tresc,
                    Rating = r.Ocena,
                    Date = r.DataDodania
                }).ToList()
            };
        }
    }
}
