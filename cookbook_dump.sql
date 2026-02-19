USE master;
GO
IF EXISTS(SELECT * FROM sys.databases WHERE name = 'UserDB') DROP DATABASE UserDB;
CREATE DATABASE UserDB;
GO
USE UserDB;
GO
CREATE TABLE rola (rola_id int IDENTITY(1,1) PRIMARY KEY, nazwa nvarchar(100) NOT NULL);
SET IDENTITY_INSERT rola ON;
INSERT INTO rola (rola_id, nazwa) VALUES (1, 'Admin');
INSERT INTO rola (rola_id, nazwa) VALUES (2, 'User');
INSERT INTO rola (rola_id, nazwa) VALUES (3, 'Guest');
SET IDENTITY_INSERT rola OFF;
GO
CREATE TABLE uzytkownik (uzytkownik_id uniqueidentifier PRIMARY KEY, login nvarchar(100) NOT NULL, email nvarchar(200) NOT NULL, haslo_hash nvarchar(500) NOT NULL, imie nvarchar(100), nazwisko nvarchar(100), rola_id int NOT NULL, data_rejestracji datetime2 NOT NULL, aktywny bit NOT NULL, FOREIGN KEY (rola_id) REFERENCES rola(rola_id));
INSERT INTO uzytkownik (uzytkownik_id, login, email, haslo_hash, imie, nazwisko, rola_id, data_rejestracji, aktywny) VALUES ('43162e24-d58e-42b0-a806-098bb60efe53', 'user', 'user@cookbook.pl', 'user', NULL, NULL, 2, '2026-01-15 22:44:14', 1);
INSERT INTO uzytkownik (uzytkownik_id, login, email, haslo_hash, imie, nazwisko, rola_id, data_rejestracji, aktywny) VALUES ('82152bb6-dc10-4a07-8121-740f80b6cab2', 'admin', 'admin@cookbook.pl', 'admin', NULL, NULL, 1, '2026-01-15 22:44:14', 1);
INSERT INTO uzytkownik (uzytkownik_id, login, email, haslo_hash, imie, nazwisko, rola_id, data_rejestracji, aktywny) VALUES ('c96d39dc-4c62-4d77-b010-fcabe92b9a54', 'user1', 'kucharz@gmail.com', 'user1', 'Adam', 'Dutkowski', 2, '2026-01-19 20:59:48', 1);
GO
USE master;
GO
IF EXISTS(SELECT * FROM sys.databases WHERE name = 'CookbookDB') DROP DATABASE CookbookDB;
CREATE DATABASE CookbookDB;
GO
USE CookbookDB;
GO
CREATE TABLE kategoria (kategoria_id int IDENTITY(1,1) PRIMARY KEY, nazwa nvarchar(100) NOT NULL);
SET IDENTITY_INSERT kategoria ON;
INSERT INTO kategoria (kategoria_id, nazwa) VALUES (1, 'Mięsne');
INSERT INTO kategoria (kategoria_id, nazwa) VALUES (2, 'Rybne');
INSERT INTO kategoria (kategoria_id, nazwa) VALUES (3, 'Kanapki');
INSERT INTO kategoria (kategoria_id, nazwa) VALUES (4, 'Z grzybów');
INSERT INTO kategoria (kategoria_id, nazwa) VALUES (5, 'Zupy');
INSERT INTO kategoria (kategoria_id, nazwa) VALUES (6, 'Wege');
INSERT INTO kategoria (kategoria_id, nazwa) VALUES (8, 'Desery');
SET IDENTITY_INSERT kategoria OFF;
GO
CREATE TABLE jednostka (jednostka_id int IDENTITY(1,1) PRIMARY KEY, skrot nvarchar(20) NOT NULL, nazwa_pelna nvarchar(50));
SET IDENTITY_INSERT jednostka ON;
INSERT INTO jednostka (jednostka_id, skrot, nazwa_pelna) VALUES (1, 'szt.', 'sztuka');
INSERT INTO jednostka (jednostka_id, skrot, nazwa_pelna) VALUES (2, 'g', 'gram');
INSERT INTO jednostka (jednostka_id, skrot, nazwa_pelna) VALUES (3, 'kg', 'kilogram');
INSERT INTO jednostka (jednostka_id, skrot, nazwa_pelna) VALUES (4, 'ml', 'mililitr');
INSERT INTO jednostka (jednostka_id, skrot, nazwa_pelna) VALUES (5, 'l', 'litr');
INSERT INTO jednostka (jednostka_id, skrot, nazwa_pelna) VALUES (6, 'szkl.', 'szklanka');
INSERT INTO jednostka (jednostka_id, skrot, nazwa_pelna) VALUES (7, 'łyżka', 'łyżka stołowa');
INSERT INTO jednostka (jednostka_id, skrot, nazwa_pelna) VALUES (8, 'łyżeczka', 'łyżeczka');
INSERT INTO jednostka (jednostka_id, skrot, nazwa_pelna) VALUES (9, 'opak.', 'opakowanie');
SET IDENTITY_INSERT jednostka OFF;
GO
CREATE TABLE skladnik (skladnik_id int IDENTITY(1,1) PRIMARY KEY, nazwa nvarchar(100) NOT NULL);
SET IDENTITY_INSERT skladnik ON;
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (1, 'Sól');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (2, 'Pieprz');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (3, 'Cukier');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (4, 'Mąka pszenna');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (5, 'Woda');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (6, 'Mleko');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (7, 'Jajka');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (8, 'Masło');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (9, 'Olej');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (10, 'Cebula');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (11, 'Czosnek');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (12, 'Pomidory');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (13, 'Ziemniaki');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (14, 'Kurczak');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (15, 'Wołowina');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (16, 'Ryż');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (17, 'Makaron');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (18, 'Ser żółty');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (19, 'Śmietana');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (20, 'Bulion');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (21, 'Papryka słodka');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (22, 'Pierś z kurczaka');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (23, 'Sos teriyaki');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (24, 'Sezam');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (25, 'Schab');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (26, 'Jajko');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (27, 'Bułka tarta');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (28, 'Mięso mielone');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (29, 'Przecier pomidorowy');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (30, 'Udka kurczaka');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (31, 'Oliwa');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (32, 'Filet z łososia');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (33, 'Cytryna');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (34, 'Koperek');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (35, 'Polędwica z dorsza');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (36, 'Panko');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (37, 'Masło klarowane');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (38, 'Makaron spaghetti');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (39, 'Tuńczyk w sosie własnym');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (40, 'Pstrąg patroszony');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (41, 'Pstrąg wędzony');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (42, 'Miks sałat');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (43, 'Musztarda');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (44, 'Chleb tostowy');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (45, 'Bekon');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (46, 'Pomidor');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (47, 'Majonez');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (48, 'Bajgiel');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (49, 'Serek puszysty');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (50, 'Łosoś wędzony');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (51, 'Chleb żytni');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (52, 'Awokado');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (53, 'Bagietka');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (54, 'Bazylia świeża');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (55, 'Bulion warzywny');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (56, 'Wołowina z kością');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (57, 'Włoszczyzna');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (58, 'Dynia hokkaido');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (59, 'Mleczko kokosowe');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (60, 'Imbir świeży');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (61, 'Buraki');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (62, 'Jabłko');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (63, 'Zakwas buraczany');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (64, 'Ogórki kiszone');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (65, 'Śmietana 18%');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (66, 'Ciecierzyca (puszka)');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (67, 'Pasta curry');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (68, 'Ryż arborio');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (69, 'Groszek zielony');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (70, 'Parmezan');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (71, 'Ser feta');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (72, 'Ogórek');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (73, 'Oliwki czarne');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (74, 'Cukinia');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (75, 'Makaron penne');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (76, 'Pesto bazyliowe');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (77, 'Orzeszki pinii');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (78, 'Mascarpone');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (79, 'Biszkopty');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (80, 'Kawa mocna');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (81, 'Jabłka');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (82, 'Mąka');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (83, 'Kasza manna');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (84, 'Czekolada gorzka');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (85, 'Cukier puder');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (86, 'Śmietanka 30%');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (87, 'Żelatyna');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (88, 'Maliny');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (89, 'Czekolada');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (90, 'Podgrzybki świeże');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (91, 'Śmietana 30%');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (92, 'Kurki');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (93, 'Ryż do risotto');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (94, 'Białe wino');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (95, 'Pieczarki');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (96, 'Grzyby leśne');
INSERT INTO skladnik (skladnik_id, nazwa) VALUES (97, 'Kapelusze kani');
SET IDENTITY_INSERT skladnik OFF;
GO
CREATE TABLE przepis (przepis_id uniqueidentifier PRIMARY KEY, uzytkownik_id uniqueidentifier NOT NULL, tytul nvarchar(200) NOT NULL, opis nvarchar(max), spos_przygotowania nvarchar(max), kategoria_id int, data_utworzenia datetime2 NOT NULL, image_path nvarchar(max), FOREIGN KEY (kategoria_id) REFERENCES kategoria(kategoria_id));
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('1bf66d59-3b6f-4c64-8c60-08e59456f066', '00000000-0000-0000-0000-000000000000', 'Bajgiel z Łososiem i Serkiem', 'Eleganckie śniadanie w nowojorskim stylu.', '1. Bajgla przekrój i opiecz.
2. Posmaruj grubo serkiem śmietankowym.
3. Ułóż łososia i kapary.', 3, '2026-01-16 13:22:51', 'assets/images/bajgiel_losos.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('7899d57c-a645-4be3-b824-1406f4b629c3', '00000000-0000-0000-0000-000000000000', 'Zupa Krem z Pomidorów', 'Gęsta, aksamitna zupa z pieczonych pomidorów.', '1. Pomidory upiecz z czosnkiem.
2. Zmiksuj z bulionem i bazylią.
3. Podawaj z kleksem śmietany.', 5, '2026-01-16 13:22:51', 'assets/images/krem_pomidorowy.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('8a7f806b-9fe2-4cde-981c-193e58d064c1', '00000000-0000-0000-0000-000000000000', 'Sałatka Grecka', 'Świeże warzywa z oryginalnym serem feta.', '1. Warzywa pokrój w grubą kostkę.
2. Dodaj oliwki i ser feta.
3. Polej oliwą i posyp oregano.', 6, '2026-01-16 13:22:51', 'assets/images/salatka_grecka.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('b9043b6a-98e7-49b5-9127-2a039f149df1', '00000000-0000-0000-0000-000000000000', 'Dorsz w Panierce Panko', 'Bardzo chrupiąca biała ryba idealna na szybki lunch.', '1. Dorsza osusz i przypraw.
2. Obtocz w jajku i panierce panko.
3. Smaż na złoty kolor.', 2, '2026-01-16 13:22:51', 'assets/images/dorsz_panko.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('3b17e836-ce79-4750-9243-3858e54b0784', '00000000-0000-0000-0000-000000000000', 'Łosoś Pieczony z Cytryną', 'Szybka i zdrowa ryba z nutą świeżości.', '1. Filet ułóż na papierze do pieczenia.
2. Nałóż plastry cytryny i posyp koperkiem.
3. Piecz 15 minut w 200°C.', 2, '2026-01-16 13:22:51', 'assets/images/losos_pieczony.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('5bdb44d8-e66c-4740-8c2e-57a701ea3dc9', '00000000-0000-0000-0000-000000000000', 'Kotlety Schabowe', 'Tradycyjny polski obiad w chrupiącej panierce.', '1. Schab rozbij tłuczkiem, oprósz solą i pieprzem.
2. Obtocz w mące, roztrzepanym jajku, a na koniec w bułce tartej.
3. Smaż na smalcu lub oleju na złoty kolor z obu stron.', 1, '2026-01-16 13:22:51', 'assets/images/schabowy.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('7ec026a8-766a-44e1-aceb-6fdb483c9fdf', '00000000-0000-0000-0000-000000000000', 'Klasyczny Gulasz Wołowy', 'Aromatyczny i sycący gulasz z miękką wołowiną w gęstym sosie.', '1. Wołowinę pokrój w kostkę i podsmaż na oleju na złoty kolor.
2. Dodaj posiekaną cebulę i czosnek, smaż jeszcze chwilę.
3. Zalej bulionem, dodaj przyprawy i duś pod przykryciem około 1,5 godziny.
4. Pod koniec dodaj pokrojoną paprykę i koncentrat pomidorowy.
5. Gotuj, aż mięso będzie całkowicie miękkie.', 1, '2026-01-16 13:22:51', 'assets/images/gulasz_wolowy.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('aa04add4-c65e-42a2-b741-721a395a1ed6', '00000000-0000-0000-0000-000000000000', 'Kanapka BLT', 'Klasyk z bekonem, sałatą i pomidorem.', '1. Bekon usmaż na chrupko.
2. Chleb stostuj i posmaruj majonezem.
3. Ułóż warstwy: sałata, pomidor, bekon.', 3, '2026-01-16 13:22:51', 'assets/images/kanapka_blt.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('8fa71dd3-f243-4d90-a0fa-7da790a706b2', '00000000-0000-0000-0000-000000000000', 'Zupa Dyniowa', 'Rozgrzewający krem z nutą imbiru.', '1. Dynię i ziemniaki pokrój w kostkę, ugotuj w bulionie.
2. Dodaj imbir i mleczko kokosowe.
3. Zblenduj na gładką masę.', 5, '2026-01-16 13:22:51', 'assets/images/zupa_dyniowa.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('be3df2b8-c6a6-488a-8c46-84c9f365ab8b', '00000000-0000-0000-0000-000000000000', 'Szarlotka Sypana', 'Najprostsze ciasto z jabłkami na świecie.', '1. Wymieszaj mąkę, kaszę mannę i cukier.
2. Jabłka zetrzyj.
3. Układaj w formie warstwy suche i jabłka, na wierzch daj masło. Piecz 50 min.', 8, '2026-01-16 13:22:51', 'assets/images/szarlotka.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('76347516-0fe9-481d-b6d5-8a695645d5f5', '00000000-0000-0000-0000-000000000000', 'Zupa Ogórkowa', 'Kwaśna i domowa zupa z tartych ogórków kiszonych.', '1. Ugotuj wywar mięsny z warzywami i ziemniakami.
2. Dodaj starte ogórki podsmażone na maśle.
3. Zabiel śmietaną.', 5, '2026-01-16 13:22:51', 'assets/images/ogorkowa.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('257590ae-3188-465d-a560-8cb1823d8332', '00000000-0000-0000-0000-000000000000', 'Mus Czekoladowy', 'Lekki i puszysty deser dla fanów czekolady.', '1. Czekoladę rozpuść w kąpieli wodnej.
2. Wymieszaj z ubitymi białkami.
3. Schładzaj w lodówce przez 3 godziny.', 8, '2026-01-16 13:22:51', 'assets/images/mus_czekoladowy.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('f45ad44b-dea6-4fb0-9ded-a11cb225513d', '00000000-0000-0000-0000-000000000000', 'Zupa Grzybowa z Podgrzybków', 'Leśny aromat zamknięty w talerzu gorącej zupy.', '1. Grzyby oczyść i pokrój, podsmaż z cebulą na maśle.
2. Dodaj wywar i ziemniaki, gotuj do miękkości.
3. Zabiel śmietaną i posyp natką.', 4, '2026-01-16 13:22:51', 'assets/images/zupa_grzybowa.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('6cab48c8-ea65-4405-880b-a86c25f8ead7', '00000000-0000-0000-0000-000000000000', 'Brownie', 'Mocno czekoladowe, wilgotne ciasto.', '1. Rozpuść masło z czekoladą.
2. Dodaj cukier, jajka i mąkę.
3. Piecz 20 minut w 180°C - nie dłużej!', 8, '2026-01-16 13:22:51', 'assets/images/brownie.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('dec9c217-0745-4370-bad1-ae7415554424', '00000000-0000-0000-0000-000000000000', 'Barszcz Czerwony', 'Czysty barszcz o głębokim rubinowym kolorze.', '1. Buraki ugotuj w bulionie z jabłkiem.
2. Dopraw zakwasem, octem i majerankiem.
3. Przecedź i podawaj z uszkami.', 5, '2026-01-16 13:22:51', 'assets/images/barszcz_czerwony.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('e55d0117-efe0-4b9e-947b-b3bb2b3e0db8', '00000000-0000-0000-0000-000000000000', 'Pieczone Udka Kurczaka', 'Chrupiąca skórka i soczyste wnętrze dzięki ziołowej marynacie.', '1. Udka natrzyj czosnkiem, majerankiem i oliwą.
2. Piecz w piekarniku nagrzanym do 180°C przez 50-60 minut.', 1, '2026-01-16 13:22:51', 'assets/images/udka_pieczone.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('fe0e814b-2a64-4d97-ae0c-b6e70fcb5dd4', '00000000-0000-0000-0000-000000000000', 'Kania Smażona w Panierce', 'Grzybowy kotlet, który smakiem przypomina schabowego.', '1. Kapelusze kani oczyść i osusz.
2. Panieruj w mące, jajku i bułce tartej.
3. Smaż na maśle na złoty kolor.', 4, '2026-01-16 13:22:51', 'assets/images/kania_panierowana.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('54bf2e28-bf80-488e-8c92-b82779d952d0', '00000000-0000-0000-0000-000000000000', 'Makaron z Pesto', 'Szybkie i klasyczne włoskie danie.', '1. Ugotuj makaron al dente.
2. Wymieszaj z zielonym pesto i odrobiną wody z gotowania.
3. Posyp orzeszkami pinii.', 6, '2026-01-16 13:22:51', 'assets/images/makaron_pesto.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('ceb86ee5-41e8-4806-a205-b868c0074fb1', '00000000-0000-0000-0000-000000000000', 'Sałatka z Wędzonym Pstrągiem', 'Lekka sałatka z rybą wędzoną na gorąco.', '1. Rybę podziel na mniejsze kawałki.
2. Wymieszaj z miksem sałat, rzodkiewką i ogórkiem.
3. Polej sosem miodowo-musztardowym.', 2, '2026-01-16 13:22:51', 'assets/images/salatka_pstrag.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('6423700c-08cb-4b61-ad55-ba49f7c51f03', '00000000-0000-0000-0000-000000000000', 'Rosół Staropolski', 'Królowa polskich zup, klarowna i esencjonalna.', '1. Mięso zalej zimną wodą, zagotuj i zdejmij szumowiny.
2. Dodaj warzywa i przyprawy.
3. Gotuj na małym ogniu przez 3 godziny.', 5, '2026-01-16 13:22:51', 'assets/images/rosol.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('e05b2f24-66c7-4623-936b-bc9ddfa3262b', '00000000-0000-0000-0000-000000000000', 'Klubowa Kanapka', 'Wielowarstwowa kanapka z kurczakiem i szynką.', '1. Użyj 3 kromek chleba.
2. Przekładaj mięsem, serem, jajkiem sadzonym i warzywami.
3. Przebij wykałaczkami i przekrój na trójkąty.', 3, '2026-01-16 13:22:51', 'assets/images/club_sandwich.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('b7c0643f-b315-4958-8303-bd9f026968bb', '00000000-0000-0000-0000-000000000000', 'Makaron z Tuńczykiem', 'Błyskawiczne danie z puszki, które smakuje wykwintnie.', '1. Ugotuj makaron.
2. Na patelni podsmaż czosnek i chili, dodaj tuńczyka i oliwki.
3. Wymieszaj z makaronem i natką pietruszki.', 2, '2026-01-16 13:22:51', 'assets/images/makaron_tunczyk.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('dd730fc9-3f31-480b-9621-c7df4d054ae0', '00000000-0000-0000-0000-000000000000', 'Placki z Cukinii', 'Lekka alternatywa dla placków ziemniaczanych.', '1. Cukinię zetrzyj, posól i odciśnij z wody.
2. Wymieszaj z jajkiem, mąką i czosnkiem.
3. Smaż małe placuszki na złoty kolor.', 6, '2026-01-16 13:22:51', 'assets/images/placki_cukinia.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('b2e02c49-41d4-4d0f-b323-c856074fc048', '00000000-0000-0000-0000-000000000000', 'Pulpety w Sosie Pomidorowym', 'Delikatne klopsiki z mielonego mięsa w domowym sosie.', '1. Mięso wymieszaj z jajkiem i namoczoną bułką, uformuj kulki.
2. Podsmaż pulpety na patelni.
3. Dodaj przecier pomidorowy i zioła, gotuj 15 minut.', 1, '2026-01-16 13:22:51', 'assets/images/pulpety_pomidorowe.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('0067851d-9b3c-493c-af5b-cc0b22cffdff', '00000000-0000-0000-0000-000000000000', 'Grzyby Smażone z Jajkiem', 'Szybka kolacja prosto z lasu.', '1. Grzyby podsmaż z cebulą na złoty kolor.
2. Wbij jajka i smaż, aż się zetną.
3. Podawaj ze świeżym chlebem.', 4, '2026-01-16 13:22:51', 'assets/images/jajecznica_grzyby.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('5ec654c1-df31-4694-b624-d1e012157a83', '00000000-0000-0000-0000-000000000000', 'Pstrąg z Masłem Czosnkowym', 'Cała ryba pieczona z aromatycznym masłem.', '1. Do środka pstrąga włóż masło wymieszane z czosnkiem.
2. Zawiń w folię i piecz 25 minut.', 2, '2026-01-16 13:22:51', 'assets/images/pstrag_maslo.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('050ba51b-4897-45a2-84c6-d89bc8aa1cbe', '00000000-0000-0000-0000-000000000000', 'Tiramisu', 'Włoski deser kawowy bez pieczenia.', '1. Żółtka ubij z cukrem i mascarpone.
2. Biszkopty nasącz w kawie z likierem.
3. Układaj warstwami i posyp kakao.', 8, '2026-01-16 13:22:51', 'assets/images/tiramisu.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('4dec8a93-2c95-4f4c-849c-d9462a310a76', '00000000-0000-0000-0000-000000000000', 'Sos Pieczarkowy', 'Uniwersalny sos do mięs, kopytek lub makaronu.', '1. Pieczarki pokrój w plastry i odparuj na patelni.
2. Dodaj cebulę i masło, smaż chwilę.
3. Wlej śmietankę i zredukuj sos.', 4, '2026-01-16 13:22:51', 'assets/images/sos_pieczarkowy.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('063e7563-388d-4017-9933-dc202c5e92e7', '00000000-0000-0000-0000-000000000000', 'Curry z Ciecierzycy', 'Orientalne i sycące danie roślinne.', '1. Podsmaż cebulę i pastę curry.
2. Dodaj ciecierzycę, pomidory z puszki i mleczko kokosowe.
3. Gotuj 20 minut, podawaj z ryżem.', 6, '2026-01-16 13:22:51', 'assets/images/curry_ciecierzyca.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('7d6c4c36-1713-48ee-8c52-e10f26a96b40', '00000000-0000-0000-0000-000000000000', 'Risotto z Kurkami', 'Sezonowe danie z najsmaczniejszymi polskimi grzybami.', '1. Kurki podsmaż krótko na maśle.
2. Przygotuj klasyczne risotto, pod koniec dodając grzyby.
3. Dopraw świeżo mielonym pieprzem.', 4, '2026-01-16 13:22:51', 'assets/images/risotto_kurki.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('1f264c7f-5f9d-4d01-88c9-e92bfbbde3eb', '00000000-0000-0000-0000-000000000000', 'Panna Cotta', 'Śmietankowy deser z sosem malinowym.', '1. Śmietankę zagotuj z cukrem i wanilią.
2. Dodaj żelatynę i wymieszaj.
3. Wlej do foremek i odstaw do stężenia.', 8, '2026-01-16 13:22:51', 'assets/images/panna_cotta.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('ea3bf4f3-ea16-4ea4-844d-ec1df50123a0', '00000000-0000-0000-0000-000000000000', 'Bruschetta z Pomidorami', 'Włoska przystawka z czosnkową nutą.', '1. Bagietkę pokrój, polej oliwą i zgrilluj.
2. Pomidory pokrój w kostkę i wymieszaj z bazylią.
3. Nałóż na pieczywo.', 3, '2026-01-16 13:22:51', 'assets/images/bruschetta.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('0fdd82d3-e544-4a25-a4e1-ed8642455aa7', '00000000-0000-0000-0000-000000000000', 'Risotto z Zielonym Groszkiem', 'Kremowy ryż z dodatkiem świeżych ziół.', '1. Ryż arborio smaż na maśle, dolewaj bulion porcjami.
2. Pod koniec dodaj groszek i starty parmezan.
3. Wymieszaj z masłem dla blasku.', 6, '2026-01-16 13:22:51', 'assets/images/risotto_groszek.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('ccde076a-0662-4207-bdf1-edbdfd3a7361', '00000000-0000-0000-0000-000000000000', 'Kurczak w Sosie Teriyaki', 'Soczyste kawałki kurczaka w słodko-słonym azjatyckim sosie.', '1. Kurczaka pokrój w kostkę i wymieszaj z sosem teriyaki.
2. Odstaw do lodówki na 30 minut.
3. Smaż na dużym ogniu przez około 8 minut.
4. Posyp ziarnami sezamu przed podaniem.', 1, '2026-01-16 13:22:51', 'assets/images/kurczak_teriyaki.jpg');
INSERT INTO przepis (przepis_id, uzytkownik_id, tytul, opis, sposob_przygotowania, kategoria_id, data_utworzenia, image_path) VALUES ('92c70714-51b5-4033-9c5d-f048d9beedd9', '00000000-0000-0000-0000-000000000000', 'Grzanki z Awokado', 'Modne i zdrowe śniadanie pełne dobrych tłuszczy.', '1. Awokado rozgnieć widelcem z sokiem z cytryny.
2. Nałóż na podpieczony chleb.
3. Posyp płatkami chili i połóż jajko w koszulce.', 3, '2026-01-16 13:22:51', 'assets/images/grzanka_awokado.jpg');
GO
CREATE TABLE przepis_skladnik (przepis_id uniqueidentifier NOT NULL, skladnik_id int NOT NULL, jednostka_id int NOT NULL, ilosc float NOT NULL, PRIMARY KEY (przepis_id, skladnik_id), FOREIGN KEY (przepis_id) REFERENCES przepis(przepis_id), FOREIGN KEY (skladnik_id) REFERENCES skladnik(skladnik_id), FOREIGN KEY (jednostka_id) REFERENCES jednostka(jednostka_id));
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('1bf66d59-3b6f-4c64-8c60-08e59456f066', 48, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('1bf66d59-3b6f-4c64-8c60-08e59456f066', 49, 2, 30);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('1bf66d59-3b6f-4c64-8c60-08e59456f066', 50, 2, 50);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('7899d57c-a645-4be3-b824-1406f4b629c3', 10, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('7899d57c-a645-4be3-b824-1406f4b629c3', 12, 3, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('7899d57c-a645-4be3-b824-1406f4b629c3', 55, 4, 500);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('8a7f806b-9fe2-4cde-981c-193e58d064c1', 12, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('8a7f806b-9fe2-4cde-981c-193e58d064c1', 71, 2, 200);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('8a7f806b-9fe2-4cde-981c-193e58d064c1', 72, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('8a7f806b-9fe2-4cde-981c-193e58d064c1', 73, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('b9043b6a-98e7-49b5-9127-2a039f149df1', 35, 2, 400);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('b9043b6a-98e7-49b5-9127-2a039f149df1', 36, 2, 100);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('b9043b6a-98e7-49b5-9127-2a039f149df1', 37, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('3b17e836-ce79-4750-9243-3858e54b0784', 32, 2, 300);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('3b17e836-ce79-4750-9243-3858e54b0784', 33, 1, 0.5);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('3b17e836-ce79-4750-9243-3858e54b0784', 34, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('5bdb44d8-e66c-4740-8c2e-57a701ea3dc9', 25, 1, 4);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('5bdb44d8-e66c-4740-8c2e-57a701ea3dc9', 26, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('5bdb44d8-e66c-4740-8c2e-57a701ea3dc9', 27, 2, 100);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('7ec026a8-766a-44e1-aceb-6fdb483c9fdf', 10, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('7ec026a8-766a-44e1-aceb-6fdb483c9fdf', 15, 2, 500);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('7ec026a8-766a-44e1-aceb-6fdb483c9fdf', 20, 4, 500);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('7ec026a8-766a-44e1-aceb-6fdb483c9fdf', 21, 7, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('aa04add4-c65e-42a2-b741-721a395a1ed6', 44, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('aa04add4-c65e-42a2-b741-721a395a1ed6', 45, 1, 3);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('aa04add4-c65e-42a2-b741-721a395a1ed6', 46, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('aa04add4-c65e-42a2-b741-721a395a1ed6', 47, 7, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('8fa71dd3-f243-4d90-a0fa-7da790a706b2', 58, 2, 800);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('8fa71dd3-f243-4d90-a0fa-7da790a706b2', 59, 4, 200);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('8fa71dd3-f243-4d90-a0fa-7da790a706b2', 60, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('be3df2b8-c6a6-488a-8c46-84c9f365ab8b', 81, 3, 1.5);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('be3df2b8-c6a6-488a-8c46-84c9f365ab8b', 82, 6, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('be3df2b8-c6a6-488a-8c46-84c9f365ab8b', 83, 6, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('76347516-0fe9-481d-b6d5-8a695645d5f5', 13, 1, 4);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('76347516-0fe9-481d-b6d5-8a695645d5f5', 64, 1, 5);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('76347516-0fe9-481d-b6d5-8a695645d5f5', 65, 4, 100);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('257590ae-3188-465d-a560-8cb1823d8332', 7, 1, 3);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('257590ae-3188-465d-a560-8cb1823d8332', 84, 2, 200);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('257590ae-3188-465d-a560-8cb1823d8332', 85, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('f45ad44b-dea6-4fb0-9ded-a11cb225513d', 20, 5, 1.5);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('f45ad44b-dea6-4fb0-9ded-a11cb225513d', 90, 2, 500);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('f45ad44b-dea6-4fb0-9ded-a11cb225513d', 91, 4, 100);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('6cab48c8-ea65-4405-880b-a86c25f8ead7', 8, 2, 150);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('6cab48c8-ea65-4405-880b-a86c25f8ead7', 82, 2, 100);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('6cab48c8-ea65-4405-880b-a86c25f8ead7', 89, 2, 200);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('dec9c217-0745-4370-bad1-ae7415554424', 61, 3, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('dec9c217-0745-4370-bad1-ae7415554424', 62, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('dec9c217-0745-4370-bad1-ae7415554424', 63, 4, 250);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('e55d0117-efe0-4b9e-947b-b3bb2b3e0db8', 11, 1, 3);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('e55d0117-efe0-4b9e-947b-b3bb2b3e0db8', 30, 1, 4);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('e55d0117-efe0-4b9e-947b-b3bb2b3e0db8', 31, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('fe0e814b-2a64-4d97-ae0c-b6e70fcb5dd4', 26, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('fe0e814b-2a64-4d97-ae0c-b6e70fcb5dd4', 27, 2, 100);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('fe0e814b-2a64-4d97-ae0c-b6e70fcb5dd4', 97, 1, 4);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('54bf2e28-bf80-488e-8c92-b82779d952d0', 75, 2, 300);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('54bf2e28-bf80-488e-8c92-b82779d952d0', 76, 2, 100);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('54bf2e28-bf80-488e-8c92-b82779d952d0', 77, 2, 20);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('ceb86ee5-41e8-4806-a205-b868c0074fb1', 41, 2, 150);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('ceb86ee5-41e8-4806-a205-b868c0074fb1', 42, 9, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('ceb86ee5-41e8-4806-a205-b868c0074fb1', 43, 8, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('6423700c-08cb-4b61-ad55-ba49f7c51f03', 14, 1, 0.5);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('6423700c-08cb-4b61-ad55-ba49f7c51f03', 56, 2, 300);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('6423700c-08cb-4b61-ad55-ba49f7c51f03', 57, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('e05b2f24-66c7-4623-936b-bc9ddfa3262b', 18, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('e05b2f24-66c7-4623-936b-bc9ddfa3262b', 22, 2, 100);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('e05b2f24-66c7-4623-936b-bc9ddfa3262b', 44, 1, 3);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('b7c0643f-b315-4958-8303-bd9f026968bb', 11, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('b7c0643f-b315-4958-8303-bd9f026968bb', 38, 2, 200);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('b7c0643f-b315-4958-8303-bd9f026968bb', 39, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('dd730fc9-3f31-480b-9621-c7df4d054ae0', 4, 1, 3);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('dd730fc9-3f31-480b-9621-c7df4d054ae0', 26, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('dd730fc9-3f31-480b-9621-c7df4d054ae0', 74, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('b2e02c49-41d4-4d0f-b323-c856074fc048', 26, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('b2e02c49-41d4-4d0f-b323-c856074fc048', 28, 2, 500);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('b2e02c49-41d4-4d0f-b323-c856074fc048', 29, 4, 400);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('0067851d-9b3c-493c-af5b-cc0b22cffdff', 7, 1, 3);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('0067851d-9b3c-493c-af5b-cc0b22cffdff', 8, 7, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('0067851d-9b3c-493c-af5b-cc0b22cffdff', 96, 2, 300);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('5ec654c1-df31-4694-b624-d1e012157a83', 8, 2, 50);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('5ec654c1-df31-4694-b624-d1e012157a83', 11, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('5ec654c1-df31-4694-b624-d1e012157a83', 40, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('050ba51b-4897-45a2-84c6-d89bc8aa1cbe', 78, 2, 500);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('050ba51b-4897-45a2-84c6-d89bc8aa1cbe', 79, 2, 200);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('050ba51b-4897-45a2-84c6-d89bc8aa1cbe', 80, 4, 250);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('4dec8a93-2c95-4f4c-849c-d9462a310a76', 10, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('4dec8a93-2c95-4f4c-849c-d9462a310a76', 86, 4, 200);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('4dec8a93-2c95-4f4c-849c-d9462a310a76', 95, 2, 400);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('063e7563-388d-4017-9933-dc202c5e92e7', 59, 4, 400);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('063e7563-388d-4017-9933-dc202c5e92e7', 66, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('063e7563-388d-4017-9933-dc202c5e92e7', 67, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('7d6c4c36-1713-48ee-8c52-e10f26a96b40', 92, 2, 200);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('7d6c4c36-1713-48ee-8c52-e10f26a96b40', 93, 2, 200);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('7d6c4c36-1713-48ee-8c52-e10f26a96b40', 94, 4, 100);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('1f264c7f-5f9d-4d01-88c9-e92bfbbde3eb', 86, 4, 400);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('1f264c7f-5f9d-4d01-88c9-e92bfbbde3eb', 87, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('1f264c7f-5f9d-4d01-88c9-e92bfbbde3eb', 88, 2, 100);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('ea3bf4f3-ea16-4ea4-844d-ec1df50123a0', 12, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('ea3bf4f3-ea16-4ea4-844d-ec1df50123a0', 53, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('ea3bf4f3-ea16-4ea4-844d-ec1df50123a0', 54, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('0fdd82d3-e544-4a25-a4e1-ed8642455aa7', 68, 2, 250);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('0fdd82d3-e544-4a25-a4e1-ed8642455aa7', 69, 2, 150);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('0fdd82d3-e544-4a25-a4e1-ed8642455aa7', 70, 2, 50);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('ccde076a-0662-4207-bdf1-edbdfd3a7361', 22, 2, 400);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('ccde076a-0662-4207-bdf1-edbdfd3a7361', 23, 4, 100);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('ccde076a-0662-4207-bdf1-edbdfd3a7361', 24, 7, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('92c70714-51b5-4033-9c5d-f048d9beedd9', 26, 1, 1);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('92c70714-51b5-4033-9c5d-f048d9beedd9', 51, 1, 2);
INSERT INTO przepis_skladnik (przepis_id, skladnik_id, jednostka_id, ilosc) VALUES ('92c70714-51b5-4033-9c5d-f048d9beedd9', 52, 1, 1);
GO
CREATE TABLE recenzja (recenzja_id uniqueidentifier PRIMARY KEY, przepis_id uniqueidentifier NOT NULL, uzytkownik_nazwa nvarchar(max), tresc nvarchar(max), ocena int NOT NULL, data_dodania datetime2 NOT NULL, FOREIGN KEY (przepis_id) REFERENCES przepis(przepis_id));
INSERT INTO recenzja (recenzja_id, przepis_id, uzytkownik_nazwa, tresc, ocena, data_dodania) VALUES ('e3807bde-c6b4-45cd-a4a5-08de54f9f7eb', '1bf66d59-3b6f-4c64-8c60-08e59456f066', 'Smakosz', 'Pyszne danie! Polecam każdemu.', 5, '2026-01-15 13:22:51');
INSERT INTO recenzja (recenzja_id, przepis_id, uzytkownik_nazwa, tresc, ocena, data_dodania) VALUES ('b0e50109-f74c-4bd3-5b6c-08de54fa47df', '1bf66d59-3b6f-4c64-8c60-08e59456f066', 'user', 'pycha!', 5, '2026-01-16 13:25:05');
INSERT INTO recenzja (recenzja_id, przepis_id, uzytkownik_nazwa, tresc, ocena, data_dodania) VALUES ('e910c11e-1c76-4306-7666-08de54fad96e', '1bf66d59-3b6f-4c64-8c60-08e59456f066', 'user', 'pycha!', 5, '2026-01-16 13:29:09');
INSERT INTO recenzja (recenzja_id, przepis_id, uzytkownik_nazwa, tresc, ocena, data_dodania) VALUES ('bacfd30c-68fe-4e3f-a587-08de581a36ac', '1bf66d59-3b6f-4c64-8c60-08e59456f066', 'user1', 'Bardzo dobre!!!', 5, '2026-01-20 12:51:14');
GO
