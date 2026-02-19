using System;
using System.Linq;
using System.Windows;
using Microsoft.EntityFrameworkCore;
using Cookbook.Data.Users;
using Cookbook.Data.Users.Entities;

namespace Cookbook.App
{
    /// <summary>
    /// Główne okno logowania do aplikacji.
    /// To tutaj użytkownik wpisuje swoje dane, a my sprawdzamy, czy może wejść.
    /// </summary>
    public partial class LoginWindow : Window
    {
        // Ciąg połączenia do bazy danych użytkowników (UserDB).
        // W prawdziwym projekcie trzymalibyśmy to w pliku konfiguracyjnym (np. appsettings.json).
        private const string ConnectionString = "Server=.;Database=UserDB;Trusted_Connection=True;TrustServerCertificate=True;";

        public LoginWindow()
        {
            InitializeComponent();
            
            // Przy starcie okna upewniamy się, że baza danych w ogóle istnieje.
            // Jeśli nie - tworzymy ją i dodajemy przykładowych użytkowników.
            EnsureDatabaseCreated();
        }

        /// <summary>
        /// Metoda sprawdzająca istnienie bazy danych i tworząca podstawowe dane (Seed).
        /// </summary>
        private void EnsureDatabaseCreated()
        {
            // Tworzymy kontekst (połączenie) do bazy UserDB
            using var context = new UsersDbContext(ConnectionString);
            
            // To polecenie Entity Framework: "Jeśli bazy nie ma, stwórz ją teraz".
            context.Database.EnsureCreated();
            
            // Jeśli tabela Uzytkownicy jest pusta, to znaczy, że to pierwsze uruchomienie.
            // Musimy dodać domyślnego Administratora i Użytkownika.
            if (!context.Uzytkownicy.Any())
            {
                // Sprawdzamy czy role już istnieją, jeśli nie - tworzymy je
                var adminRole = context.Role.FirstOrDefault(r => r.Nazwa == "Admin");
                var userRole = context.Role.FirstOrDefault(r => r.Nazwa == "User");

                if (adminRole == null) { adminRole = new Rola { Nazwa = "Admin" }; context.Role.Add(adminRole); }
                if (userRole == null) { userRole = new Rola { Nazwa = "User" }; context.Role.Add(userRole); }
                
                // Zapisujemy role, żeby dostały swoje ID
                context.SaveChanges();

                // Dodajemy konto Administratora (login: admin, hasło: admin)
                context.Uzytkownicy.Add(new Uzytkownik 
                {
                    Id = Guid.NewGuid(),
                    Login = "admin", 
                    HasloHash = "admin", // UWAGA: W prawdziwej aplikacji hasła muszą być haszowane!
                    Email = "admin@cookbook.pl",
                    RolaId = adminRole.Id,
                    DataRejestracji = DateTime.Now
                });

                // Dodajemy konto Zwykłego Użytkownika (login: user, hasło: user)
                context.Uzytkownicy.Add(new Uzytkownik 
                {
                    Id = Guid.NewGuid(),
                    Login = "user", 
                    HasloHash = "user", 
                    Email = "user@cookbook.pl",
                    RolaId = userRole.Id,
                    DataRejestracji = DateTime.Now
                });

                // Zapisujemy zmiany w bazie
                context.SaveChanges();
            }
        }

        /// <summary>
        /// Obsługa kliknięcia przycisku "Zaloguj".
        /// </summary>
        private void LoginButton_Click(object sender, RoutedEventArgs e)
        {
            // 1. Pobieramy to, co wpisał użytkownik w okienka
            string username = UsernameBox.Text;
            string password = PasswordBox.Password;

            // 2. Tworzymy połączenie z bazą danych
            using var context = new UsersDbContext(ConnectionString);

            // 3. Pytamy bazę danych: "Czy znasz kogoś o takim loginie?"
            // Używamy .Include, aby od razu pobrać też informacje o Roli tego użytkownika.
            var uzytkownikDb = context.Uzytkownicy
                .Include(u => u.Rola)
                .FirstOrDefault(u => u.Login == username);

            // 4. Weryfikacja:
            // - czy użytkownik istnieje (nie jest null)
            // - czy hasło się zgadza
            if (uzytkownikDb != null && uzytkownikDb.HasloHash == password)
            {
                // Tworzymy obiekt sesji 'User', którego używa nasza aplikacja (Cookbook.App).
                // Przepisujemy dane z bazy do obiektu w pamięci.
                var appUser = new User 
                {
                    Username = uzytkownikDb.Login, 
                    Role = uzytkownikDb.Rola?.Nazwa ?? "User" 
                };

                // Jeśli wszystko się zgadza - otwieramy główne okno programu!
                OpenMainWindow(appUser);
            }
            else
            {
                // A jak coś jest źle, wyświetlamy komunikat błędu.
                MessageBox.Show("Błędny login lub hasło.", "Błąd", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        /// <summary>
        /// Obsługa kliknięcia "Zarejestruj". Otwiera okno rejestracji.
        /// </summary>
        private void RegisterButton_Click(object sender, RoutedEventArgs e)
        {
            var registerWindow = new RegisterWindow(ConnectionString);
            registerWindow.Owner = this; // Ustawiamy rodzica okna
            
            // Jeśli rejestracja się powiodła (zwróciła true)...
            if (registerWindow.ShowDialog() == true)
            {
                // ...to wpisujemy od razu login do pola, żeby było wygodniej
                UsernameBox.Text = registerWindow.LoginTextBox.Text;
                PasswordBox.Password = ""; // Hasło użytkownik musi wpisać sam
            }
        }

        /// <summary>
        /// Obsługa wejścia jako Gość (bez logowania).
        /// </summary>
        private void GuestButton_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                // Tworzymy użytkownika o roli "Guest".
                // Gość ma ograniczone uprawnienia (np. tylko odczyt, brak dodawania opinii).
                var guestUser = new User { Username = "Gość", Role = "Guest" };
                OpenMainWindow(guestUser);
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Błąd wejścia jako gość: {ex.Message}\n\n{ex.StackTrace}", "Błąd krytyczny", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        /// <summary>
        /// Metoda pomocnicza do otwierania głównego okna i zamykania logowania.
        /// </summary>
        private void OpenMainWindow(User user)
        {
            var mainWindow = new MainWindow(user);
            mainWindow.Show();
            this.Close(); // Zamykamy okno logowania
        }
    }
}