using System.IO;
using System.Linq;
using Cookbook.Data.Recipes;
using Xunit;

namespace Cookbook.Tests
{
    public class FileRecipeRepositoryTests
    {
        private const string TestFile = "test_recipes.json";

        public FileRecipeRepositoryTests()
        {
            // Clean up before each test
            if (File.Exists(TestFile))
            {
                File.Delete(TestFile);
            }
        }

        [Fact]
        public void Add_ShouldAddRecipe()
        {
            var repo = new FileRecipeRepository(TestFile);
            var recipe = new Recipe { Title = "Test" };

            repo.Add(recipe);

            var all = repo.GetAll();
            Assert.Single(all);
            Assert.Equal("Test", all.First().Title);
        }

        [Fact]
        public void GetById_ShouldReturnRecipe()
        {
            var repo = new FileRecipeRepository(TestFile);
            var recipe = new Recipe { Title = "Test" };
            repo.Add(recipe);

            // Fetch the ID that was generated
            var savedId = repo.GetAll().First().Id;

            var retrieved = repo.GetById(savedId);

            Assert.NotNull(retrieved);
            Assert.Equal("Test", retrieved.Title);
        }

        [Fact]
        public void Delete_ShouldRemoveRecipe()
        {
            var repo = new FileRecipeRepository(TestFile);
            var recipe = new Recipe { Title = "Test" };
            repo.Add(recipe);
            
            var savedId = repo.GetAll().First().Id;

            repo.Delete(savedId);

            Assert.Empty(repo.GetAll());
        }

        [Fact]
        public void Update_ShouldModifyRecipe()
        {
            var repo = new FileRecipeRepository(TestFile);
            var recipe = new Recipe { Title = "Original" };
            repo.Add(recipe);
            
            var savedRecipe = repo.GetAll().First();
            savedRecipe.Title = "Updated";

            repo.Update(savedRecipe);

            var updated = repo.GetById(savedRecipe.Id);
            Assert.Equal("Updated", updated.Title);
        }
    }
}