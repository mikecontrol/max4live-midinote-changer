# Max for Live – MIDI Note Changer

`MidiNoteChanger` to prosty efekt MIDI dla Ableton Live 12 (Max for Live), który transponuje naciśnięte nuty do najbliższego dźwięku z wybranej skali i wizualizuje naciśnięty klawisz na mini-klawiaturze.

## Co robi

- Odbiera nuty MIDI (np. z klawiatury sterującej lub klipu).
- Sprawdza, jak daleko dźwięk jest od zadanego **roota** (dźwięku bazowego).
- Przesuwa nutę do najbliższego dźwięku z wybranej **skali**.
- Zachowuje oktawy i poprawnie obsługuje **note-off** (dzięki czemu nuty nie „wiszczą”).
- Wyświetla wizualnie, który z 12 półtonów został właśnie zagrany.

## Pliki w repozytorium

| Plik | Opis |
|------|------|
| `scaleProcessor.js` | Logika transponowania w JavaScript (używana przez `[js scaleProcessor.js]`). |
| `MidiNoteChanger.maxpat` | Patcher Max/MSP gotowy do otwarcia w Max for Live. |
| `README.md` | Ten plik. |

## Jak zainstalować w Abletonie

1. Pobierz wszystkie pliki z tego repozytorium do jednego folderu.
2. Upewnij się, że `scaleProcessor.js` leży **w tym samym folderze** co `MidiNoteChanger.maxpat`.
3. Otwórz Ableton Live 12.
4. Utwórz nową ścieżkę MIDI i dodaj na nią **Max MIDI Effect** z browsera (*Max for Live → Max MIDI Effect*).
5. Kliknij ikonę klucza (Edit) na urządzeniu, żeby otworzyć edytor Maxa.
6. W Maxie wybierz **File → Open** i otwórz plik `MidiNoteChanger.maxpat`.
7. Jeśli wszystko działa, wybierz **File → Save As** i zapisz urządzenie jako plik `.amxd` w folderze *User Library/Presets/MIDI Effects/Max MIDI Effect*.
8. Gotowe! Możesz teraz przeciągać `.amxd` na ścieżki MIDI w Abletonie.

## Sterowanie

- **Root** (`live.numbox`): dźwięk bazowy w zakresie `0–11`, gdzie `0 = C`, `1 = C#`, …, `11 = B`.
- **Scale** (`live.menu`): wybór jednej z wbudowanych skal:
  - Major / Minor
  - Dorian / Phrygian / Lydian / Mixolydian
  - Minor Pentatonic / Major Pentatonic
  - Blues / Chromatic
- **live.grid**: 12-klawiszowa wizualizacja – zapala się klawisz odpowiadający transponowanej nucie.
- **message box**: pokazuje aktualny root + skalę oraz ostatnią transformatę, np. `in: C# -> out: C`.

## Dostępne skale w kodzie

Skale zdefiniowane są w `scaleProcessor.js` jako stopnie względem roota (w półtonach):

```javascript
major: [0, 2, 4, 5, 7, 9, 11]
minor: [0, 2, 3, 5, 7, 8, 10]
dorian: [0, 2, 3, 5, 7, 9, 10]
phrygian: [0, 1, 3, 5, 7, 8, 10]
lydian: [0, 2, 4, 6, 7, 9, 11]
mixolydian: [0, 2, 4, 5, 7, 9, 10]
minorPentatonic: [0, 3, 5, 7, 10]
majorPentatonic: [0, 2, 4, 7, 9]
blues: [0, 3, 5, 6, 7, 10]
chromatic: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
```

Chcesz dodać własną skalę? Wystarczy dopisać ją do obiektu `scales` w pliku `scaleProcessor.js` i dodać jej nazwę do menu w `MidiNoteChanger.maxpat`.

## Uwaga techniczna

Plik `.amxd` (gotowe urządzenie Abletona) nie jest tu zamieszczony, ponieważ jest to format binarny Maxa. Zamiast tego dostajesz źródło (`maxpat` + `js`), które otwierasz raz w Maxie i zapisujesz jako `.amxd`.

## Licencja

MIT – rób z tym co chcesz.
