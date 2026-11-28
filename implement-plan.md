# Implementation Plan: Book Store (Flutter)

A single-app Flutter project with a **static, local-only data layer**. No backend, no Firebase, no network calls. All content (books, users, liked books) lives in Dart code.

---

## 1. Goal & Scope

Build a complete, runnable, null-safe Flutter 3.x phone app called **Book Store** with these screens:

Landing, Language, Login, Create Account, Complete Profile, Welcome, Home (with drawer), Book Detail, Account, Privacy Policy, Contact Us.

**Hard constraints**
- No network calls, no external DB, no real user data.
- Every poster (the person who "listed" a book) is a hard-coded random person.
- Missing image assets must render a placeholder, never crash.
- Every file must be complete and compilable.

## 2. Assumptions

- Flutter 3.x, Dart null safety.
- `assets/images/landing-page1.jpg` is supplied by the user.
- Book covers and avatars may be missing; placeholders are used.
- Only English is offered on the Language screen.
- A demo account exists so Login works on first run.

## 3. Project Structure

```
book_store/
├── pubspec.yaml
├── assets/images/
│   ├── landing-page1.jpg        # user-supplied (required)
│   ├── book1.jpg ... book8.jpg  # optional covers
│   └── avatar1.png ... avatar8.png  # optional avatars
└── lib/
    ├── main.dart
    ├── models/
    │   ├── book.dart
    │   ├── genre.dart
    │   └── user.dart
    ├── data/
    │   └── static_data.dart
    ├── state/
    │   └── app_state.dart
    ├── theme/
    │   └── app_theme.dart
    ├── screens/
    │   ├── landing_screen.dart
    │   ├── language_screen.dart
    │   ├── login_screen.dart
    │   ├── create_account_screen.dart
    │   ├── complete_profile_screen.dart
    │   ├── welcome_screen.dart
    │   ├── home_screen.dart
    │   ├── book_detail_screen.dart
    │   ├── account_screen.dart
    │   ├── privacy_policy_screen.dart
    │   └── contact_us_screen.dart
    └── widgets/
        ├── app_drawer.dart
        ├── book_card.dart
        ├── recommended_card.dart
        ├── genre_chip.dart
        └── safe_image.dart       # asset image with placeholder fallback
```

## 4. Implementation Phases

### Phase 0: Project setup
1. `flutter create book_store`, then clear the default counter app.
2. Write `pubspec.yaml`: Flutter SDK dependency, `assets: - assets/images/`. Add `provider` only if chosen for state; otherwise use a plain `ChangeNotifier` + `InheritedNotifier`/`setState`. Keep it minimal.
3. Create the folder skeleton above.

### Phase 1: Models & static data
- `Book`: `id, title, genre, price, description, postedAt (DateTime), posterName, posterPhone, posterAvatar, cover`.
- `Genre`: `name` (and optional icon).
- `User`: `name, email, password (demo only), gender, phone, imagePath`; mutable or with `copyWith`.
- `static_data.dart`:
  - `allBooks`: at least 8 books with hard-coded random poster people (name, avatar path, phone number).
  - `genres`: Fiction, Mystery, Romance, Sci-Fi, Biography, Children.
  - `demoUsers`: one demo account (e.g. `demo@bookstore.test` / `demo1234`, clearly labeled placeholder).
  - `recommendedBookIds`: subset of books for the slider.

### Phase 2: State (`app_state.dart`)
A single in-memory store exposing:
- `List<User> users`, `User? currentUser`
- `List<Book> likedBooks`
- `login(email, password) -> bool`
- `register(email, password) -> User` (sets `currentUser`)
- `updateProfile(imagePath, gender, phone)`
- `toggleLike(Book)`, `isLiked(Book)`
- `signOut()`

Use `ChangeNotifier` so Home, Detail and Account rebuild on like changes. Expose it via `Provider` or a small `InheritedNotifier`.

### Phase 3: Theme & shared widgets
- `app_theme.dart`: `ThemeData` with a consistent `ColorScheme.fromSeed`, readable text theme, rounded input decoration, and elevated button style.
- `safe_image.dart`: tries `Image.asset` with `errorBuilder` returning a placeholder `Container` (icon + label). Used for every cover, avatar and the landing background.
- Buttons use `InkWell`/`ElevatedButton`/`ListTile` so tap feedback is visible.

### Phase 4: Entry flow screens
| Screen | Key behavior |
|---|---|
| **Landing** | Full-screen `landing-page1.jpg` (`BoxFit.cover`), centered "Welcome to Book Store". Tap anywhere or auto-advance (Timer, ~3s, cancelled in `dispose`) to Language. |
| **Language** | Same background, bottom sheet-style section "Choose Your Language", single "English" tile. Tap goes to Login. |

### Phase 5: Authentication flow (4 pages, in order)
1. **Login**: title "Welcome to Book Store", email and password fields, Login button (validates against `users`), "Create an Account" link. On success go to Home; on failure show a SnackBar.
2. **Create Account**: email, password, confirm password; validate format, length and match; reject duplicate emails; on submit go to Complete Profile.
3. **Complete Profile**: image chosen from a static gallery of asset avatars (a grid dialog; no `image_picker`, which keeps it offline and dependency-free), gender (Male / Female / Other), phone (numeric keyboard). Save to the in-memory user, then go to Welcome.
4. **Welcome**: title "Welcome to Book Store", shown only after first-time registration; button enters Home (`pushNamedAndRemoveUntil`).

### Phase 6: Home screen
- `AppBar` with the hamburger toggle (`Scaffold.drawer`).
- `AppDrawer` items, exactly: **Home, Account, View Book Store, Privacy and Policy, Contact Us, Sign out**.
  - View Book Store scrolls or navigates to the All Books section.
  - Sign out clears `currentUser` and returns to Login (clearing the stack).
- Body is a `SingleChildScrollView` or `CustomScrollView` with three stacked sections:
  1. **Book Genre**: horizontal `ListView` of `GenreChip`s; tapping filters All Books (optional) or highlights.
  2. **Recommended Books**: horizontal `PageView` (with `viewportFraction`) or horizontal `ListView` of large cards.
  3. **All Books**: vertical list/grid (`shrinkWrap: true`, `NeverScrollableScrollPhysics` inside the outer scroll view).
- Tapping any book goes to Book Detail with that `Book`.

### Phase 7: Book Detail
Shows title, genre, price, description, posted date and time (formatted manually, with no `intl` dependency, or `intl` if added), and the poster's name, avatar and phone number. A heart `IconButton` calls `toggleLike` and reflects `isLiked` via `AnimatedBuilder`/`Consumer`.

### Phase 8: Account, Privacy, Contact
- **Account**: top profile card (image left; name, gender, email, phone right); below, "Your Liked Books" as cards from `likedBooks`, with an empty state message; tapping opens Book Detail.
- **Privacy Policy**: clearly placeholder text.
- **Contact Us**: placeholder contact details (no real data, no form submission, or a form that only shows a SnackBar).

### Phase 9: Routing (`main.dart`)
Named routes: `/`, `/language`, `/login`, `/create-account`, `/complete-profile`, `/welcome`, `/home`, `/account`, `/privacy`, `/contact`. Book Detail uses `onGenerateRoute` or `MaterialPageRoute` with arguments. Initial route is `/` (Landing).

### Phase 10: Polish & verification
- Check overflow on small screens (e.g. 360x640); use `Expanded`, `Flexible`, `ListView`, `SingleChildScrollView`.
- Wrap form screens in `SingleChildScrollView` so the keyboard does not cause overflow.
- Remove the asset image temporarily and confirm placeholders render.
- Run `flutter analyze` and `flutter run`.

## 5. Navigation Flow

```
Landing → Language → Login ──(success)──────────────→ Home
                       │                               ↑
                       └→ Create Account → Complete Profile → Welcome
Home ⇄ Drawer: Account | View Book Store | Privacy | Contact | Sign out (→ Login)
Home / Account → Book Detail
```

## 6. Code Conventions

- Clean, null-safe Dart; `const` constructors where possible.
- Short inline comment at the top of each screen describing its purpose.
- Brief `// TODO:` comments only where the user must add real image assets.
- No network packages; no Firebase.

## 7. Deliverable Format (when generating the code)

The final answer should be markdown structured as:
1. Assumptions (3 to 5 bullets)
2. Project Structure (folder tree)
3. `pubspec.yaml`
4. Source files, one fenced Dart block each, headed by its path, in this order: `main.dart`; models; `static_data.dart`; `app_state.dart`; screens; widgets
5. Run Instructions (add the asset, `flutter pub get`, `flutter run`)
6. Self-Check checklist with brief rationale (no chain-of-thought)

## 8. Acceptance Checklist

- [x] All 4 authentication pages exist and are reachable in the correct order.
- [x] Landing and Language screens use `landing-page1.jpg` full-screen.
- [x] Language screen offers only English and navigates to Login on tap.
- [x] Home shows a horizontal genre list, a horizontal recommended slider and a vertical all-books list.
- [x] Drawer contains exactly: Home, Account, View Book Store, Privacy and Policy, Contact Us, Sign out.
- [x] Book Detail shows title, genre, price, description, posted date and time, and poster phone number.
- [x] Like/heart toggles and persists in memory; liked books appear on Account.
- [x] Account shows profile card plus tappable liked books.
- [x] At least 8 books and 6 genres in static data; poster data hard-coded.
- [x] No network or backend code anywhere.
- [x] Missing assets show placeholders instead of crashing.
- [x] No overflow errors on typical phone sizes; buttons show tap feedback.
- [x] Every file is complete and compiles (`flutter analyze` clean).

## 9. Risks & Decisions

| Item | Decision |
|---|---|
| State management | `ChangeNotifier` store (with `provider` or `InheritedNotifier`); keeps it minimal |
| Profile image | Static avatar gallery instead of `image_picker`, which avoids platform permissions and keeps it offline |
| Missing assets | Central `SafeImage` widget with `errorBuilder` fallback |
| Passwords | Stored in plain text in memory for demo only; labeled as such, never persisted |
| Data persistence | In-memory only, so data resets on app restart (intentional) |

## 10. Open Note

The source spec was cut off mid-sentence in its final Self-Check line ("Book detail shows title, genre…"). The checklist items above complete it from the Book Detail requirements stated earlier in the spec.
