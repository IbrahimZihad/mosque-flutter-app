# Audit log – Halmstads Moské Flutter app

**Date:** 2026-12-26
**Scope:** `F:\Ibrahim\mosque-flutter-app` (Flutter 3.24 / Dart 3.5), compared with the reference Next.js site `F:\Ibrahim\halmstad-moske` named in `README.md`.
**Method:** full source review of `lib/`, `test/`, `assets/`, `web/`, `android/`, `ios/`, `pubspec.yaml`, `README.md`; static/text & data comparison with the reference site (routes, `src/lib/*`, seeded DB, components); health checks.

## Health check

| Check | Result |
|---|---|
| `flutter pub get` | OK (needed first; initial `--no-pub` failed with 40 missing-package errors) |
| `flutter analyze --no-pub` | **No issues found!** |
| `flutter test` | **6/6 tests pass** (`test/widget_test.dart`) |
| `flutter build web --release` | **Succeeded** (`build/web`, includes `flutter_service_worker.js`) |

No source files were modified by the audit.

---

## 1. Missing features / content compared with the reference website

### 1.1 “Om moskén” (About the mosque) page — **High**
- **Website:** `/om-mosken` (`src/app/(site)/om-mosken/page.tsx`) has a dedicated hero + five bilingual paragraphs about Halmstads Islamiska Församling, location, goals, activities, funding and vision. Linked from `SiteHeader` and `SiteFooter`.
- **Flutter:** No corresponding screen or destination (`lib/core/app_destination.dart`). `MoreScreen._AboutPanel` (`lib/screens/more_screen.dart:163`) is *“Om appen”* (about the app), not about the mosque; footer has no link.
- **Fix:** Add an About the mosque screen/section with the SV/EN presentation text and link it from “Mer” and the footer.

### 1.2 Tawkit integration / link — **High**
- **Website:** Dedicated `/tawkit` page plus an embedded `TawkitWidget` (`https://www.tawkit.net/widget.js`, Halmstad, ISNA, adjustment `-1,-1,-1,-1,0,0`) and SV/EN Tawkit links in the `/bonetider` page (`src/app/(site)/bonetider/page.tsx:80-104`).
- **Flutter:** No Tawkit section, link or method note anywhere in `lib/`; `lib/screens/prayer_screen.dart` only shows the app's own timetable.
- **Fix:** At minimum add a Tawkit info card with external SV/EN links and the method description; a web-only `WebView` embed can mirror the widget.

### 1.3 Direct contact form submission and embedded map — **High**
- **Website:** `ContactForm` + `submitContact` server action persists `ContactInquiry` rows with Zod validation, GDPR consent, honeypot and rate limiting (`5 / 10 min`), visible to admins in `/admin/meddelanden`; `/kontakt` embeds a Google Maps iframe.
- **Flutter:** `lib/screens/contact_screen.dart` validates and requires consent, but only opens a `mailto:` draft (`contact_screen.dart:80-90`) — nothing reaches the mosque without a configured mail client, and there is no server/inbox. Maps opens externally via `url_launcher` (`contact_screen.dart:552`) instead of an inline map.
- **Fix:** Decide whether offline-only `mailto:` is intentional (it is documented in `README.md`); if parity is required, add a server endpoint + inquiry handling and an inline map (or `google_maps_flutter` / web iframe).

### 1.4 PWA install flow, QR code and `?install=1` — **Medium**
- **Website:** Footer “Installera appen” column with a runtime QR to `/?install=1`, `PwaInstall` modal handling `beforeinstallprompt`/`appinstalled` and iOS “Add to Home Screen” instructions; `manifest.ts` sets `orientation: "portrait-primary"`.
- **Flutter:** `web/manifest.json` + generated `flutter_service_worker.js` exist (so basic PWA caching works), but there is no install button, no QR, no `?install=1` handling, no iOS instructions, and `orientation` is missing from `web/manifest.json`.
- **Fix:** Add a web install prompt/iOS guide and QR to the footer (or link to a hosted install QR).

### 1.5 Prayer countdown phases (adhan / iqamah / preparation) — **Medium**
- **Website:** `useNow.ts:getPrayerCountdown` tracks three phases: countdown to adhan, “iqamah in …” between adhan and iqamah, and “Prepare for prayer” for 10 minutes after iqamah; `TimelinePrayer` carries `iqamahInstant`.
- **Flutter:** `PrayerService.nextPrayer` / `secondsUntil` (`lib/data/prayer_service.dart:263-274`) only count down to the next adhan; `TimelinePrayer` has no `iqamahInstant`. Unused strings `nextPrayerNow`, `tomorrowLabel`, `noTimes`, `everyFriday` in `lib/l10n/app_strings.dart` suggest these states were planned.
- **Fix:** Add `iqamahInstant` to `TimelinePrayer` and phase-aware countdown UI on Home and Prayer screens.

### 1.6 Prayer overrides, notes and configurable settings — **Medium (design limitation)**
- **Website:** Admin `/admin/bonetider` supports per-day manual time overrides, per-prayer offsets, calculation method (12), high-latitude rule (4), Jumu'ah/Khutbah times and day notes; `ResolvedPrayerDay` exposes `notes` and `overridden`.
- **Flutter:** `PrayerService.settings` is a hardcoded `const PrayerSettings()` (`prayer_service.dart:30`); `notes: null`, `overridden: false` are hardcoded (`prayer_service.dart:194-195`); unused `overrideBadge` string. Any timetable change requires editing `prayer_reference.dart` and shipping a new build (`README.md:90-92`).
- **Fix:** Add optional bundled override file/JSON (or remote config) so mosque staff can publish corrections without a rebuild.

### 1.7 No content synchronisation with the website DB — **Medium (design limitation)**
- **Website:** Announcements, services, campaigns, donation info, inspiration, Quran, prayer settings and inquiries are DB-backed with 8 admin management pages (`/admin/aktuellt`, `/admin/verksamhet`, `/admin/stod`, …).
- **Flutter:** Everything is a compiled-in snapshot: `lib/data/site_content.dart`, `assets/data/quran.json`, `lib/data/prayer_reference.dart`. New announcements, updated campaign totals or corrected prayer times never reach installed users without an app release.
- **Fix:** If the app is meant to stay live, add an opt-in offline-first sync endpoint (cached snapshot + delta refresh).

### 1.8 Reminder notifications — **Medium**
- **Website:** `PrayerReminderToggle.tsx` requests `Notification.requestPermission()` when enabled (though it also does not schedule OS delivery).
- **Flutter:** `AppController` only stores a boolean (`lib/core/app_controller.dart:22,77-82`) and `PrayerScreen` shows an in-app banner 15 minutes before the next prayer (`prayer_screen.dart:153-156,241-251`). No permission request, no local notification scheduling, no background/foreground-service delivery, and no `POST_NOTIFICATIONS` Android permission. Unused `reminderOn`/`reminderOff` strings.
- **Fix:** Add `flutter_local_notifications` (or platform channels), request permission, schedule per-prayer notifications, and add Android `POST_NOTIFICATIONS`.

### 1.9 Web metadata / SEO — **Low**
- **Website:** `src/app/layout.tsx` defines full metadata (title template, keywords, author, OG `sv_SE`/`en_GB` + OG image, Twitter `summary_large_image`, canonical/alternates, robots, viewport), plus `sitemap.ts`, `robots.ts`, `/api/health` and security headers (`next.config.ts`).
- **Flutter:** `web/index.html` has only title, description, theme-color and basic `og:title`/`og:description`/`og:type`; no OG image, Twitter card, keywords, canonical, sitemap/robots or security headers; `web/manifest.json` has `categories: ["lifestyle","education"]` vs website `["education","lifestyle","social"]`.
- **Fix:** Add the missing `<meta>` tags (hosting still controls HTTP headers).

### 1.10 Footer links — **Low**
- **Website footer:** “Innehåll” links `/bonetider`, `/tawkit`, `/aktuellt`, `/verksamhet`, `/om-mosken`; bottom bar links `/integritetspolicy` and “Utvecklad ideellt av Myfasset AB” (`https://myfasset.se`); plus install QR/button.
- **Flutter footer** (`lib/widgets/app_footer.dart:64-149`): no `/tawkit` or `/om-mosken` links, privacy listed under “Innehåll” instead of bottom bar, and `footer.developedBy` is plain non-clickable text (no `https://myfasset.se` link).

---

## 2. Flutter-specific defects and omissions

### 2.1 Prayer-time fallback is not equivalent to the website's seasonal calibration — **High**
- `lib/data/prayer_reference.dart` copies the website's `REFERENCE_TIMETABLE` verbatim: 71 entries covering **68 exact dates (`2026-11-01..12`, `2026-12-01..31`, `2027-01-01..25`)** plus three `2030-12-26..28` duplicates of 2026-12-26..28.
- `monthlyTemplate` flattens those to MM-DD→times with **last-entry-wins** (`prayer_reference.dart:530-533`). `PrayerService._computeBaseTimes` (`prayer_service.dart:128-150`) then:
  1. reuses the exact same clock time for that MM-DD **in every year** when the MM-DD exists (ignoring seasonal drift);
  2. falls back to uncalibrated `adhan_dart` when the MM-DD is absent (e.g. all of Feb–Oct).
- The website (`src/lib/prayer-times.ts:getSeasonalCorrection`) instead computes astronomical times for the date and interpolates per-prayer corrections from the reference points. Flutter's winter dates match because they are exact entries, but outside `2026-11-01..2027-01-25` the two apps can disagree.
- The `2030-12-26..28` entries overwrite the 2026 keys in `monthlyTemplate` (currently with identical values, so no visible error, but a fragile pattern).
- **Fix:** Port `getSeasonalReferencePoints` / `getSeasonalCorrection` from `prayer-times.ts`, or ship a full year of official times.

### 2.2 No URL routing / deep links — **Medium**
- `lib/main.dart` uses `home: const AppShell()` and `lib/screens/app_shell.dart` switches screens with `IndexedStack`. There are no routes for `/koranen/<slug>`, `/bonetider?month=YYYY-MM`, `/tawkit`, etc.; browser back/forward, shareable links, web URL restoration and platform deep-link intent filters are absent. `PopScope` simply returns to Home from any screen.
- **Fix:** Add `go_router` (or `Navigator` routes) with URL sync on web and Android/iOS intent filters.

### 2.3 Jumu'ah tile never marked as passed — **Medium (bug)**
- `lib/screens/home_screen.dart:522-530` hardcodes `passed: false` for the Jumu'ah tile, while the five daily tiles use `PrayerService.hasPassed(...)`. The website's `PrayerHero.isPassed("jumuah")` correctly dims it after Friday's iqamah. On Fridays after 12:15 the Flutter tile stays fully opaque.
- **Fix:** Use `PrayerService.hasPassed(todayKey, today.jumuah.iqamah, nowUtc)` (and guard with `todayKey == PrayerService.todayKey(nowUtc)` as the website does).

### 2.4 Announcement filtering ignores `startsAt` and `published` — **Low (bug)**
- `SiteContent.activeAnnouncements` (`lib/data/site_content.dart:280-292`) only checks `endsAt`; the website filters `published === true`, `startsAt <= now` and `(endsAt == null || endsAt > now)`. `DateTime.now()` is also device-local rather than `Europe/Stockholm`.
- **Fix:** Add `startsAt` gating and a `published` flag to `Announcement`.

### 2.5 All nine screens stay alive with active timers — **Medium (performance)**
- `AppShell` builds all 9 screens inside `IndexedStack` (`app_shell.dart:82-108`). `HomeScreen` and `PrayerScreen` each run a 1-second `Timer.periodic` continuously (`home_screen.dart:50`, `prayer_screen.dart:48`), and `PulseDot` / `InspirationSlideshow` (`inspiration_slideshow.dart:28,43`) keep animating/ticking even on inactive tabs.
- **Fix:** Gate timers/animations on tab visibility (`TickerMode`, `Visibility`, or pause/resume callbacks in `AppShell`).

### 2.6 Hijri date calculation uses a different calendar implementation — **Low**
- `PrayerService.hijri` (`prayer_service.dart:280-291`) uses the `hijri: ^3.0.1` tabular Umm al-Qura algorithm plus a hardcoded month-name list; the website uses `Intl.DateTimeFormat('…‑u‑ca‑islamic‑umalqura')`. Tabular and observed Umm al-Qura can differ by ±1 day at month boundaries.

### 2.7 Unchecked `launchUrl` results — **Low**
- `lib/widgets/app_footer.dart:90` and `lib/screens/contact_screen.dart:552,584` ignore the `bool` returned by `launchUrl`; if no mail/map app is installed, the tap fails silently.

### 2.8 Unused localisation strings (27) — **Low (unfinished UI)**
`lib/l10n/app_strings.dart` defines 27 `final String` fields never referenced in `lib/`, indicating planned-but-missing UI:
- Donations/Swish: `swishQr`, `scan`, `customAmount`, `quickGift`, `donateCta`, `donateInfo`
- Prayer/time: `overrideBadge`, `nextPrayerNow`, `tomorrowLabel`, `noTimes`, `reminderOn`, `reminderOff`, `everyFriday`
- Quran: `audioUnsupported`, `allVerses`, `ayahOfTheDay`, `chooseSurah`, `verse`
- General/nav: `back`, `loading`, `seeAll`, `menu`, `mainNav`, `openEmail`, `phoneLabel`, `inspirationLabel`, `otherLocaleName`

### 2.9 Limited automated test coverage — **Medium**
- `test/widget_test.dart` has only **6 tests**: 2 formatter tests, 3 `PrayerService` tests, 1 widget test (language toggle on `MoreScreen`).
- No tests for: `PrayerScreen` Today/Week/Month & CSV export, `HomeScreen` tiles/countdown, `QuranScreen` reader/audio/surah switching, `ContactScreen` validation & `mailto:`, `SupportScreen` copy/campaigns, `InspirationSlideshow`, `AppShell` navigation/deep links, locale switching of all strings, or prayer-time parity with the reference timetable/seasonal calibration.

---

## 3. Platform / release readiness

| Area | Gap |
|---|---|
| **Android** (`android/app/build.gradle`, `AndroidManifest.xml`) | No release `signingConfig` / `key.properties`; `POST_NOTIFICATIONS` permission absent; no deep-link intent-filter; build.gradle still contains the default `TODO: Specify your own unique Application ID` comment (value itself is set to `se.halmstadmoske.halmstad_moske`). |
| **iOS** (`ios/Runner.xcodeproj/project.pbxproj`, `Info.plist`) | No `DEVELOPMENT_TEAM` set → cannot archive/sign for distribution until configured in Xcode; no notification capability; `CFBundleLocalizations` sv/en and `mailto` query scheme are present. |
| **Web** (`web/index.html`, `web/manifest.json`) | Missing install UI/QR, `orientation`, SEO/OG/Twitter metadata (see 1.4, 1.9); no custom service worker beyond Flutter's generated one. |
| **Content refresh** | No update mechanism for bundled data without a new store/web release (see 1.7). |

---

## 4. Verified as present / at parity (not missing)

- All core public screens exist: Home, Bönetider, Koranen, Verksamhet, Stöd, Kontakt, Aktuellt, Integritetspolicy + “Mer” on mobile.
- SV/EN dictionaries, local persistence (`shared_preferences`), responsive phone/tablet/desktop layouts, gold/navy glass styling, background image, logo, bundled fonts (`PlusJakartaSans`, `JetBrainsMono`, `Amiri`), and branded app icons on Android/iOS/Web.
- Quran dataset matches the site exactly: **9 surahs / 324 ayahs**, SV + EN translations and `everyayah.com` audio URLs; transliteration toggle, 3 font sizes, per-ayah/sequential audio playback, progress bar and auto-scroll.
- 12 inspiration items, 3 announcements, 6 service programs, 2 donation campaigns, Swish/Bankgiro details, org number, address, Jumu'ah/Khutbah times, visitor guide, 12-section GDPR policy — all match the seeded reference content.
- Today/Week/Month timetable with month navigation and CSV share (clipboard + `share_plus`), 1-second live countdown, bilingual date/Hijri display.
- Offline-first design (no backend, no analytics/tracking; only Quran audio streams online) as stated in `README.md`.
- Admin panel (`/admin/*`) is website-only and intentionally not ported to the offline app.

---

## 5. Suggested priority order

1. **P0** – Fix prayer-time fallback to match the website's seasonal calibration (`2.1`).
2. **P0** – Fix Jumu'ah `passed` state (`2.3`) and gate inactive-screen timers (`2.5`).
3. **P1** – Add “Om moskén” (`1.1`), Tawkit link/info (`1.2`), countdown phases (`1.5`), URL routing/deep links (`2.2`).
4. **P1** – Decide on contact submission & inline map (`1.3`) and reminder notifications (`1.8`).
5. **P2** – PWA install/QR flow (`1.4`), override/notes support (`1.6`), web metadata/footer links (`1.9`, `1.10`), announcement filtering (`2.4`), expand tests (`2.9`).
6. **P3** – Release signing/team configuration (`§3`), remove or implement unused strings (`2.8`), minor polish (`2.6`, `2.7`).
