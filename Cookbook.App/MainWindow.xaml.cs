using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media.Imaging;
using Cookbook.Data.Recipes;
using Cookbook.Data.Users;

namespace Cookbook.App
{
    /// <summary>
    /// Główne okno aplikacji, serce programu.
    /// Tutaj wyświetlana jest lista przepisów, szczegóły oraz obsługa przycisków.
    /// </summary>
    public partial class MainWindow : Window
    {
        private readonly IRecipeRepository _repository; // Nasz "magazyn" z danymi (baza danych)
        private readonly User _currentUser;             // Zalogowany użytkownik
        private List<Recipe> _allRecipes = new List<Recipe>(); // Lista wszystkich pobranych przepisów
        private string _currentCategory = "Wszystkie";  // Aktualnie wybrana kategoria filtrowania

        /// <summary>
        /// Konstruktor głównego okna.
        /// </summary>
        /// <param name="user">Obiekt zalogowanego użytkownika przekazany z okna logowania.</param>
        public MainWindow(User user)
        {
            InitializeComponent();
            _currentUser = user;
            
            // Konfiguracja połączenia z bazą danych
            string connectionString = "Server=.;Database=CookbookDB;Trusted_Connection=True;TrustServerCertificate=True;";
            var context = new RecipesDbContext(connectionString);
            
            // Inicjalizacja repozytorium (warstwa dostępu do danych)
            _repository = new SqlServerRecipeRepository(context);

            SetupUI();     // Ustawienie widoczności przycisków
            LoadRecipes(); // Pobranie danych z bazy
        }

        // Konstruktor bezparametrowy dla Designera WPF (żeby podgląd działał w Visual Studio)
        public MainWindow() : this(new User { Username = "Designer", Role = "Admin" }) { }

        /// <summary>
        /// Konfiguruje interfejs w zależności od uprawnień użytkownika.
        /// </summary>
        private void SetupUI()
        {
            Title = $"Smakołyk - Zalogowany jako: {_currentUser.Username} ({_currentUser.Role})";

            // Jeśli użytkownik jest Adminem, pokazujemy przyciski edycji/usuwania/dodawania.
            bool isAdmin = _currentUser.Role == "Admin";
            AddButton.Visibility = isAdmin ? Visibility.Visible : Visibility.Collapsed;
            EditButton.Visibility = isAdmin ? Visibility.Visible : Visibility.Collapsed;
            DeleteButton.Visibility = isAdmin ? Visibility.Visible : Visibility.Collapsed;
        }

        /// <summary>
        /// Pobiera przepisy z bazy danych i odświeża widok.
        /// </summary>
        private void LoadRecipes()
        {
            _allRecipes = _repository.GetAll(); // Pobierz wszystko z bazy
            ApplyFilter();                      // Zastosuj aktualne filtry (kategoria, wyszukiwanie)
        }

        /// <summary>
        /// Kluczowa metoda filtrowania listy przepisów.
        /// </summary>
        private void ApplyFilter()
        {
            var searchText = SearchTextBox.Text?.Trim().ToLower() ?? "";
            
            // Bierzemy wszystkie przepisy na "stół", żeby zacząć wybierać
            var filtered = _allRecipes.AsEnumerable();

            // Krok 1: Jeśli wybrano konkretną kategorię (np. "Zupy"), to zostawiamy tylko zupy
            if (_currentCategory != "Wszystkie")
            {
                filtered = filtered.Where(r => r.Category == _currentCategory);
            }

            // Krok 2: Jeśli coś wpisano w wyszukiwarkę, szukamy tego w tytule LUB w składnikach
            if (!string.IsNullOrEmpty(searchText))
            {
                filtered = filtered.Where(r => 
                    r.Title.ToLower().Contains(searchText) || 
                    r.Ingredients.Any(i => i.Name.ToLower().Contains(searchText))
                );
            }

            // Na koniec pokazujemy na ekranie (ListView) to, co zostało po filtrowaniu
            RecipesListControl.ItemsSource = filtered.ToList();
        }

        /// <summary>
        /// Obsługa kliknięcia w kategorię po lewej stronie.
        /// </summary>
        private void CategoryButton_Click(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && btn.Content is string category)
            {
                _currentCategory = category;
                CategoryTitleText.Text = category; // Zmieniamy nagłówek na górze
                ShowListView();     // Wracamy do widoku listy
                ApplyFilter();      // Filtrujemy
            }
        }

        /// <summary>
        /// Obsługa przycisku "Szukaj".
        /// </summary>
        private void SearchButton_Click(object sender, RoutedEventArgs e)
        {
            ApplyFilter(); // Tylko filtrujemy, nie pobieramy od nowa z bazy
            ShowListView();
        }

        /// <summary>
        /// Kliknięcie w kafelek przepisu ("Zobacz przepis").
        /// </summary>
        private void ViewRecipe_Click(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && btn.Tag is string recipeId)
            {
                var recipe = _allRecipes.FirstOrDefault(r => r.Id == recipeId);
                if (recipe != null)
                {
                    ShowDetailsView(recipe); // Przełączamy widok na szczegóły
                }
            }
        }

        /// <summary>
        /// Pomocnicza metoda: Pokaż listę, ukryj szczegóły.
        /// </summary>
        private void ShowListView()
        {
            RecipesListScrollViewer.Visibility = Visibility.Visible;
            DetailsGrid.Visibility = Visibility.Collapsed;
            EditButton.IsEnabled = false; // Na liście nie można edytować konkretnego przepisu
            DeleteButton.IsEnabled = false;
        }

        /// <summary>
        /// Pomocnicza metoda: Pokaż szczegóły, ukryj listę.
        /// Wypełnia pola tekstowe danymi wybranego przepisu.
        /// </summary>
        private void ShowDetailsView(Recipe recipe)
        {
            RecipesListScrollViewer.Visibility = Visibility.Collapsed;
            DetailsGrid.Visibility = Visibility.Visible;

            // Wypełnianie danych
            DetailTitle.Text = recipe.Title;
            DetailDescription.Text = recipe.Description;
            DetailIngredients.Text = string.Join(Environment.NewLine, recipe.Ingredients); // Lista składników w nowych liniach
            DetailInstructions.Text = recipe.Instructions;
            
            // Sortujemy opinie od najnowszych
            ReviewsListControl.ItemsSource = recipe.Reviews.OrderByDescending(r => r.Date).ToList();
            
            // Czyścimy formularz dodawania opinii
            ReviewCommentBox.Text = "";
            RatingComboBox.SelectedIndex = 4; // Domyślnie 5 gwiazdek
            
            // Zapamiętujemy ID przepisu w Tagu (niewidoczny schowek), żeby wiedzieć co komentujemy
            DetailsGrid.Tag = recipe.Id;
            
            // Pokaż/Ukryj sekcję dodawania opinii w zależności od roli
            if (_currentUser.Role == "Guest")
            {
                 AddReviewSection.Visibility = Visibility.Collapsed;
            }
            else
            {
                 AddReviewSection.Visibility = Visibility.Visible;
            }

            // Ładowanie obrazka (zabezpieczone przed błędem, gdy pliku nie ma)
            if (!string.IsNullOrEmpty(recipe.ImagePath))
            {
                try
                {
                    var bitmap = new BitmapImage();
                    bitmap.BeginInit();
                    bitmap.UriSource = new Uri(recipe.ImagePath, UriKind.RelativeOrAbsolute);
                    bitmap.CacheOption = BitmapCacheOption.OnLoad; // Ważne dla wydajności
                    bitmap.EndInit();
                    DetailImage.Source = bitmap;
                }
                catch { DetailImage.Source = null; }
            }
            else
            {
                DetailImage.Source = null;
            }

             // Jeśli Admin, to włączamy przyciski edycji/usuwania dla tego konkretnego przepisu
             if (_currentUser.Role == "Admin")
             {
                 EditButton.IsEnabled = true;
                 EditButton.Tag = recipe.Id;
                 DeleteButton.IsEnabled = true;
                 DeleteButton.Tag = recipe.Id;
             }
        }

        /// <summary>
        /// Obsługa przycisku "Dodaj Przepis" (tylko Admin).
        /// </summary>
        private void AddButton_Click(object sender, RoutedEventArgs e)
        {
            var units = _repository.GetUnits(); // Pobieramy listę jednostek (kg, szt)
            var editor = new RecipeEditorWindow(units);
            
            // Jeśli użytkownik zapisał nowy przepis...
            if (editor.ShowDialog() == true)
            {
                _repository.Add(editor.ResultRecipe); // ...dodajemy go do bazy
                LoadRecipes(); // ...i odświeżamy listę
            }
        }

        /// <summary>
        /// Obsługa przycisku "Edytuj" (tylko Admin).
        /// </summary>
        private void EditButton_Click(object sender, RoutedEventArgs e)
        {
            // Sprawdzamy, czy jesteśmy w widoku szczegółów i mamy ID przepisu
            if (DetailsGrid.Visibility == Visibility.Visible && EditButton.Tag is string recipeId)
            {
                var recipe = _allRecipes.FirstOrDefault(r => r.Id == recipeId);
                if (recipe != null)
                {
                    var units = _repository.GetUnits();
                    var editor = new RecipeEditorWindow(units, recipe); // Przekazujemy przepis do edycji
                    
                    if (editor.ShowDialog() == true)
                    {
                        _repository.Update(editor.ResultRecipe); // Aktualizacja w bazie
                        LoadRecipes(); // Odświeżenie listy (pobranie zmian)
                        
                        // Musimy też odświeżyć widok szczegółów, żeby pokazał nowe dane
                        var updatedRecipe = _allRecipes.FirstOrDefault(r => r.Id == recipeId);
                        if (updatedRecipe != null) ShowDetailsView(updatedRecipe);
                    }
                }
            }
        }

        /// <summary>
        /// Obsługa przycisku "Usuń" (tylko Admin).
        /// </summary>
        private void DeleteButton_Click(object sender, RoutedEventArgs e)
        {
            if (DetailsGrid.Visibility == Visibility.Visible && DeleteButton.Tag is string recipeId)
            {
                var result = MessageBox.Show("Czy na pewno chcesz usunąć ten przepis?", "Potwierdź", MessageBoxButton.YesNo, MessageBoxImage.Warning);
                if (result == MessageBoxResult.Yes)
                {
                    _repository.Delete(recipeId); // Usunięcie z bazy
                    LoadRecipes();
                    ShowListView(); // Wracamy do listy, bo przepis zniknął
                }
            }
        }

        /// <summary>
        /// Obsługa dodawania nowej opinii.
        /// </summary>
        private void AddReview_Click(object sender, RoutedEventArgs e)
        {
            // Najpierw "bramkarz" sprawdza: Czy jesteś gościem?
            // Goście mogą tylko oglądać, nie mogą pisać opinii!
            if (_currentUser.Role == "Guest")
            {
                MessageBox.Show("Musisz być zalogowany, aby dodać opinię.", "Odmowa dostępu", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (DetailsGrid.Tag is string recipeId)
            {
                // Pobieramy tekst komentarza i wybraną ocenę (gwiazdki)
                var content = ReviewCommentBox.Text;
                var ratingStr = (RatingComboBox.SelectedItem as ComboBoxItem)?.Content?.ToString() ?? "5";
                
                if (int.TryParse(ratingStr, out int rating))
                {
                    // Tworzymy nową opinię i "przyklejamy" do niej autora oraz dzisiejszą datę
                    var review = new Review
                    {
                        Author = _currentUser.Username,
                        Content = content,
                        Rating = rating,
                        Date = DateTime.Now
                    };

                    // Wysyłamy gotową opinię do bazy danych
                    _repository.AddReview(recipeId, review);
                    
                    // Przeładowujemy dane, żeby zobaczyć nową opinię
                    LoadRecipes(); 
                    var updatedRecipe = _allRecipes.FirstOrDefault(r => r.Id == recipeId);
                    if (updatedRecipe != null)
                    {
                        ShowDetailsView(updatedRecipe);
                    }
                }
            }
        }
    }
}