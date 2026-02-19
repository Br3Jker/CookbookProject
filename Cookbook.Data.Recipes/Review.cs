using System;

namespace Cookbook.Data.Recipes
{
    public class Review
    {
        public string Author { get; set; } = string.Empty;
        public string Content { get; set; } = string.Empty;
        public int Rating { get; set; }
        public DateTime Date { get; set; }
    }
}