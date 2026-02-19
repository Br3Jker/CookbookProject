using System;
using System.Linq;
using System.Windows;
using Cookbook.Data.Users;
using Cookbook.Data.Users.Entities;

namespace Cookbook.App
{
    /// <summary>
    /// Okno rejestracji nowego użytkownika.
    /// </summary>
    public partial class RegisterWindow : Window
    {
        private readonly string _connectionString;

        public RegisterWindow(string connectionString)
        {
            InitializeComponent();
            _connectionString = connectionString;
        }

        /// <summary>
        /// Obsługa kliknięcia "Zarejestruj".
        /// </summary>
        private void Register_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                // 1. Pobieramy dane z formularza
                var login = LoginTextBox.Text.Trim();
                var email = EmailTextBox.Text.Trim();
                var password = PasswordBox.Password;
                var firstName = FirstNameTextBox.Text.Trim();
                var lastName = LastNameTextBox.Text.Trim();

                // 2. Walidacja: Czy pola obowiązkowe są wypełnione?
                if (string.IsNullOrWhiteSpace(login) || string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password))
                {
                    MessageBox.Show("Pola Login, Email oraz Hasło są wymagane.", "Błąd walidacji", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                // Walidacja: Czy email ma małpę?
                if (!email.Contains("@"))
                {
                    MessageBox.Show("Podaj poprawny adres email.", "Błąd walidacji", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                using var context = new UsersDbContext(_connectionString);

                // 3. Sprawdzenie unikalności: Czy taki login już istnieje?
                if (context.Uzytkownicy.Any(u => u.Login == login))
                {
                    MessageBox.Show("Taki login jest już zajęty.", "Błąd rejestracji", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                // Pobieramy domyślną rolę "User" dla nowego konta
                var userRole = context.Role.FirstOrDefault(r => r.Nazwa == "User") ?? new Rola { Nazwa = "User" };

                // 4. Tworzenie obiektu nowego użytkownika
                var newUser = new Uzytkownik
                {
                    Id = Guid.NewGuid(),
                    Login = login,
                    Email = email,
                    HasloHash = password, // W produkcji należy używać haszowania (np. BCrypt)!
                    Imie = string.IsNullOrWhiteSpace(firstName) ? null : firstName,
                    Nazwisko = string.IsNullOrWhiteSpace(lastName) ? null : lastName,
                    Rola = userRole,
                    DataRejestracji = DateTime.Now,
                    Aktywny = true
                };

                // 5. Zapis do bazy danych
                context.Uzytkownicy.Add(newUser);
                context.SaveChanges();

                MessageBox.Show("Konto zostało utworzone pomyślnie!", "Sukces", MessageBoxButton.OK, MessageBoxImage.Information);
                DialogResult = true; // Zwracamy sukces do okna logowania
                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Błąd podczas rejestracji: {ex.Message}", "Błąd krytyczny", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void Cancel_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false; // Anulowano
            Close();
        }
    }
}
