using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;

namespace Cookbook.Data.Recipes
{
    public class FileRecipeRepository : IRecipeRepository
    {
        private readonly string _filePath;
        private List<Recipe> _recipes;

        public FileRecipeRepository(string filePath = "recipes.json")
        {
            _filePath = filePath;
            _recipes = LoadFromFile();
        }

        public List<Recipe> GetAll()
        {
            return _recipes;
        }

        public Recipe? GetById(string id) // Changed int to string
        {
            return _recipes.FirstOrDefault(r => r.Id == id);
        }

        public void Add(Recipe recipe)
        {
            recipe.Id = Guid.NewGuid().ToString(); // Generate string ID
            _recipes.Add(recipe);
            SaveToFile();
        }

        public void Update(Recipe recipe)
        {
            var existing = GetById(recipe.Id);
            if (existing != null)
            {
                var index = _recipes.IndexOf(existing);
                _recipes[index] = recipe;
                SaveToFile();
            }
        }

        public void Delete(string id) // Changed int to string
        {
            var recipe = GetById(id);
            if (recipe != null)
            {
                _recipes.Remove(recipe);
                SaveToFile();
            }
        }

        public void AddReview(string recipeId, Review review)
        {
            var recipe = GetById(recipeId);
            if (recipe != null)
            {
                recipe.Reviews.Add(review);
                SaveToFile();
            }
        }

        public List<string> GetUnits()
        {
            return new List<string> { "szt.", "g", "kg", "ml", "l", "łyżka", "łyżeczka", "szklanka", "opakowanie" };
        }

        private List<Recipe> LoadFromFile()
        {
            if (!File.Exists(_filePath))
                return new List<Recipe>();

            var json = File.ReadAllText(_filePath);
            return JsonSerializer.Deserialize<List<Recipe>>(json) ?? new List<Recipe>();
        }

        private void SaveToFile()
        {
            var json = JsonSerializer.Serialize(_recipes);
            File.WriteAllText(_filePath, json);
        }
    }
}