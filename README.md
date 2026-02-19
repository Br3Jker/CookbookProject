## Cookbook – aplikacja do zarządzania przepisami

**Cookbook** to projekt zaliczeniowy z przedmiotu dotyczącym programowania / inżynierii oprogramowania.  
Jest to aplikacja napisana w **.NET / C#** jako rozwiązanie typu **Visual Studio Solution** składające się z kilku projektów warstwowych (aplikacja, logika danych, testy).

### Cel projektu

- **Zarządzanie przepisami kulinarnymi** – przechowywanie, przeglądanie i wyszukiwanie przepisów.  
- **Praca z użytkownikami** – obsługa danych użytkowników (np. autorów przepisów).  
- **Praktyka wzorców i architektury** – podział na warstwy, testy jednostkowe, praca z bazą danych.

Projekt powstał jako **praca zaliczeniowa** i ma pokazać:

- umiejętność zaprojektowania i zaimplementowania kompletnej aplikacji,  
- wykorzystanie bazy danych (strukturę opisuje zrzut `cookbook_dump.sql`),  
- tworzenie testów (`Cookbook.Tests`),  
- przygotowanie pełnej **dokumentacji technicznej i użytkowej**.

### Struktura rozwiązania

- `Cookbook.App` – główny projekt aplikacji (warstwa prezentacji / logiki aplikacyjnej).  
- `Cookbook.Data.Users` – logika i modele związane z użytkownikami.  
- `Cookbook.Data.Recipes` – logika i modele związane z przepisami.  
- `Cookbook.Tests` – testy jednostkowe / integracyjne dla kluczowych elementów aplikacji.  
- `DbCleaner` – pomocniczy projekt narzędziowy do pracy z danymi.  
- `cookbook_dump.sql` – zrzut struktury / danych bazy wykorzystywanej przez aplikację.  
- `przepisy.json` – przykładowe dane z przepisami.  
- `dokumentacja_ksiazka.pdf` / `dokumentacja_ksiazka.docx` – **obszerna dokumentacja projektu**, przygotowana na potrzeby zaliczenia przedmiotu.

### Wymagania

- **Visual Studio 2022** (lub kompatybilne) z obsługą platformy **.NET**.  
- Lokalna instancja bazy danych zgodna z konfiguracją w projekcie (szczegóły w dokumentacji i w pliku `cookbook_dump.sql`).

### Uruchomienie

1. Sklonuj repozytorium z GitHuba.  
2. Otwórz plik rozwiązania `Cookbook.sln` w Visual Studio.  
3. Przywróć paczki NuGet (Visual Studio zrobi to zazwyczaj automatycznie przy pierwszym buildzie).  
4. Skonfiguruj połączenie z bazą danych zgodnie z dokumentacją i/lub zaimportuj `cookbook_dump.sql`.  
5. Ustaw projekt startowy (`Cookbook.App`) i uruchom aplikację w trybie **Debug**.

### Kontekst akademicki

Projekt został przygotowany jako **zaliczenie przedmiotu akademickiego**, dlatego:

- posiada rozbudowaną, formalną dokumentację (`dokumentacja_ksiazka.pdf` / `.docx`),  
- kładzie nacisk na poprawność architektury, testowanie oraz czytelność kodu,  
- może zawierać elementy stworzone specjalnie pod wymagania prowadzącego (np. konkretne wzorce, raporty, podział na warstwy).

Repozytorium ma służyć jako **portfolio** oraz punkt odniesienia do dyskusji o architekturze, jakości kodu i dokumentacji w projektach akademickich.

