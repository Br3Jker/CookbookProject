using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Windows;
using Cookbook.Data.Recipes;
using Microsoft.Win32;

namespace Cookbook.App
{
    /// <summary>
    /// Okno edytora przepisów. Służy zarówno do dodawania nowych, jak i edycji istniejących.
    /// </summary>
    public partial class RecipeEditorWindow : Window
    {
        // Obiekt przepisu, nad którym pracujemy (wynik działania okna).
        public Recipe ResultRecipe { get; private set; }
        
        // Kolekcja składników powiązana z widokiem (DataGrid).
        // ObservableCollection automatycznie odświeża widok, gdy dodamy/usuniemy element.
        private ObservableCollection<RecipeIngredient> _ingredients;
        
        public List<string> AvailableUnits { get; private set; }

        /// <summary>
        /// Konstruktor okna.
        /// </summary>
        /// <param name="units">Lista dostępnych jednostek miary (np. kg, szt, ml)</param>
        /// <param name="recipeToEdit">Opcjonalnie: Przepis do edycji. Jeśli null -> tryb dodawania nowego.</param>
        public RecipeEditorWindow(List<string> units, Recipe? recipeToEdit = null)
        {
            InitializeComponent();
            AvailableUnits = units;

            // Sztywna lista kategorii do wyboru (można by ją też pobierać z bazy).
            var categories = new[] { "Mięsne", "Rybne", "Kanapki", "Z grzybów", "Zupy", "Wege", "Desery" };
            CategoryComboBox.ItemsSource = categories;

            if (recipeToEdit != null)
            {
                // *** TRYB EDYCJI ***
                Title = "Edytuj Przepis";
                ResultRecipe = recipeToEdit;
                
                // Wypełniamy pola danymi z istniejącego przepisu
                TitleTextBox.Text = recipeToEdit.Title;
                CategoryComboBox.SelectedItem = recipeToEdit.Category;
                DescriptionTextBox.Text = recipeToEdit.Description;
                ImageTextBox.Text = recipeToEdit.ImagePath;
                InstructionsTextBox.Text = recipeToEdit.Instructions;
                
                // Kopiujemy składniki do nowej kolekcji, żeby operować na kopii w oknie
                _ingredients = new ObservableCollection<RecipeIngredient>(recipeToEdit.Ingredients);
            }
            else
            {
                // *** TRYB DODAWANIA NOWEGO ***
                Title = "Nowy Przepis";
                ResultRecipe = new Recipe();
                CategoryComboBox.SelectedItem = "Mięsne"; // Domyślna kategoria
                _ingredients = new ObservableCollection<RecipeIngredient>();
            }

            // Wiążemy tabelkę składników z naszą kolekcją
            IngredientsDataGrid.ItemsSource = _ingredients;
            UnitColumn.ItemsSource = AvailableUnits;
        }

        /// <summary>
        /// Obsługa przycisku "Przeglądaj..." do wyboru zdjęcia.
        /// </summary>
        private void BrowseImage_Click(object sender, RoutedEventArgs e)
        {
            var openFileDialog = new OpenFileDialog
            {
                Filter = "Obrazy (*.jpg;*.png;*.jpeg)|*.jpg;*.png;*.jpeg|Wszystkie pliki (*.*)|*.*",
                InitialDirectory = Environment.GetFolderPath(Environment.SpecialFolder.MyPictures)
            };

            // Jeśli użytkownik wybrał plik i kliknął OK
            if (openFileDialog.ShowDialog() == true)
            {
                // Wpisujemy ścieżkę do pola tekstowego
                ImageTextBox.Text = openFileDialog.FileName;
            }
        }

        /// <summary>
        /// Zapisywanie przepisu (przycisk "Zapisz").
        /// </summary>
        private void Save_Click(object sender, RoutedEventArgs e)
        {
            // 1. Walidacja: Sprawdzamy, czy tytuł nie jest pusty.
            if (string.IsNullOrWhiteSpace(TitleTextBox.Text))
            {
                MessageBox.Show("Tytuł jest wymagany.", "Błąd walidacji", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            // 2. Przepisujemy dane z formularza do obiektu przepisu
            ResultRecipe.Title = TitleTextBox.Text;
            ResultRecipe.Category = CategoryComboBox.SelectedItem as string ?? "Mięsne";
            ResultRecipe.Description = DescriptionTextBox.Text;
            ResultRecipe.ImagePath = ImageTextBox.Text;
            ResultRecipe.Instructions = InstructionsTextBox.Text;
            
            // 3. Aktualizujemy listę składników (filtrujemy puste wiersze, jeśli ktoś dodał pusty)
            ResultRecipe.Ingredients = _ingredients.Where(i => !string.IsNullOrWhiteSpace(i.Name)).ToList();

            // 4. Mówimy programowi: "Udało się, zamykamy okno z sukcesem!"
            DialogResult = true;
            Close();
        }

        private void Cancel_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false; // Anulowano
            Close();
        }
    }
}
