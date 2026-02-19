using System.Collections.Generic;

namespace Cookbook.Data.Recipes
{
    public interface IRecipeRepository
    {
        List<Recipe> GetAll();
        Recipe? GetById(string id); // Changed int to string
        void Add(Recipe recipe);
        void Update(Recipe recipe);
        void Delete(string id); // Changed int to string
        void AddReview(string recipeId, Review review);
        List<string> GetUnits();
    }
}