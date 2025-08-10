# Arkanoid - Gra w Godot

Prosta implementacja klasycznej gry Arkanoid w Godot Engine używając GDScript.

## Jak grać

- Użyj klawiszy A/D lub strzałek lewo/prawo do poruszania paletką
- Odbijaj piłkę paletką, aby niszczyć kolorowe klocki
- Nie pozwól piłce spaść poniżej paletki
- Zniszcz wszystkie klocki, aby wygrać
- Masz 3 życia

## Struktura projektu

- `Main.gd` - Główna logika gry, tworzenie klocków, punktacja
- `Ball.gd` - Logika piłki, odbicia, kolizje
- `Paddle.gd` - Sterowanie paletką
- `Brick.gd` - Logika klocków
- `*.tscn` - Pliki scen dla każdego obiektu

## Funkcje

- System punktacji (10 punktów za klocek)
- 3 życia
- Kolorowe klocki (różne kolory dla różnych rzędów)
- Restart gry po game over
- Fizyka odbić od paletki (kąt zależy od miejsca uderzenia)

## Wymagania

- Godot Engine 4.x

## Uruchomienie

1. Otwórz projekt w Godot Engine
2. Uruchom scenę Main.tscn
3. Graj!
