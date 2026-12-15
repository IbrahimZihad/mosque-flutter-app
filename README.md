# Halmstads Moské – Flutter-app

En offline-först Flutter-app för Halmstads Moské, byggd utifrån webbplatsen i
`../halmstad-moske`. Appen samlar bönetider, Koranen, verksamhet, nyheter,
kontakt och stöd till moskén i ett gemensamt gränssnitt för telefon, surfplatta,
iPad/iPod och webben.

## Funktioner

- **Bönetider** – dagens tider, veckoschema och månadstabell baserade på
  moskéns publicerade referensschema. Countdown och nästa bön uppdateras live.
- **Jumu'ah** – fredagens khutbah och iqamah visas separat.
- **Koranen** – utvalda suror med arabisk text, translitterering och svensk
  översättning. Recitation streamas från `everyayah.com`.
- **Verksamhet** – koranskola, studiebesök, vigsel, ungdomsverksamhet m.m.
- **Aktuellt** – nyheter och evenemang med kategori, datum och fastnåling.
- **Stöd** – Swish, Bankgiro, månadsgivande och pågående insamlingar.
- **Kontakt** – kontaktformulär som skapar ett `mailto:`-utkast, karta,
  adress, öppettider och besöksguide.
- **Integritet** – fullständig GDPR-policy på svenska och engelska.
- **Språk** – svenska och engelska, sparas lokalt.
- **Påminnelse** – lokal inställning med påminnelsebanner i appen.
- **Responsivt** – bottennavigering på telefon och sidomeny på surfplatta/desktop.

## Teknik

- Flutter 3.24 (Dart 3.5)
- `adhan_dart` för bönetidsberäkning med moskéns inställningar
- `hijri` för Umm al-Qura-hijridatum
- `shared_preferences` för lokala inställningar
- `url_launcher` för e-post, kartor och externa länkar
- `just_audio` för koranrecitation
- `share_plus` för att dela månadsschemat som CSV
- `intl` för datum- och sifferformatering

Ingen backend eller databas används. Innehåll och bönetider ligger i appen så
att de fungerar offline. Endast koranljudet kräver internet.

## Köra

```bash
flutter pub get
flutter run
```

Välj enhet med `flutter devices` och till exempel:

```bash
flutter run -d chrome
flutter run -d windows
```

## Bygga

```bash
flutter build web --release
flutter build apk --release
flutter build ios --release   # kräver macOS och Xcode
```

Webbversionen hamnar i `build/web`. Android kräver Android SDK och Java 17.
iOS kräver macOS, Xcode och Apple-utvecklarkonto för signering.

## Struktur

```
lib/
  core/       färger, tema, formatering, inställningar, navigation
  data/       bönetider, referensschema, innehåll, Koranen
  l10n/       svenska och engelska texter
  models/     datamodeller
  screens/    appens sidor
  widgets/    återanvändbara komponenter
assets/
  data/       quran.json
  fonts/      Plus Jakarta Sans, JetBrains Mono, Amiri
  images/     bakgrund och logotyp som buntas med appen
design-assets/  originalbilder som inte behövs i apppaketet
```

## Integritet

Appen använder inga spårningscookies, konton eller extern analys. Språkval,
påminnelse och Koran-inställningar sparas endast lokalt på enheten.
Kontaktformuläret skickar inget till en server – det öppnar användarens egen
e-postapp.

## Tips

Bönetiderna utgår från moskéns schema och Europe/Stockholm med manuell
sommartidsberäkning. Om schemat uppdateras redigeras
`lib/data/prayer_reference.dart`.
