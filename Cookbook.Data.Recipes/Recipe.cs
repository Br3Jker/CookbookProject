using System.Collections.Generic;

namespace Cookbook.Data.Recipes
{
    public class Recipe
    {
        public string Id { get; set; } = string.Empty; // Changed from int to string for UUID support
        public string Title { get; set; } = string.Empty;
        public string Category { get; set; } = "Inne";
        public string Description { get; set; } = string.Empty;
        public List<RecipeIngredient> Ingredients { get; set; } = new List<RecipeIngredient>();
        public string Instructions { get; set; } = string.Empty;
        public string? ImagePath { get; set; }
        public List<Review> Reviews { get; set; } = new List<Review>();
    }

    public class RecipeIngredient
    {
        public double Amount { get; set; } = 1.0;
        public string Unit { get; set; } = "szt.";
        public string Name { get; set; } = string.Empty;

        public override string ToString() => $"{Amount} {Unit} {Name}";
    }
}