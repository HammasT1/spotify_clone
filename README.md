<div align="center">

<img src="docs/readme/banner.svg" alt="Spotify Clone: a Flutter music app" width="100%"/>

<br/>

<a href="https://flutter.dev"><img src="https://img.shields.io/badge/Flutter-3.47-42C83C?style=for-the-badge&logo=flutter&logoColor=white&labelColor=0D0C0C" alt="Flutter"/></a>
<a href="https://dart.dev"><img src="https://img.shields.io/badge/Dart-3.9-42C83C?style=for-the-badge&logo=dart&logoColor=white&labelColor=0D0C0C" alt="Dart"/></a>
<a href="https://bloclibrary.dev"><img src="https://img.shields.io/badge/State-BLoC-42C83C?style=for-the-badge&logo=bloc&logoColor=white&labelColor=0D0C0C" alt="BLoC"/></a>
<a href="https://firebase.google.com"><img src="https://img.shields.io/badge/Auth-Firebase-42C83C?style=for-the-badge&logo=firebase&logoColor=white&labelColor=0D0C0C" alt="Firebase"/></a>
<img src="https://img.shields.io/badge/Platforms-Android%20·%20iOS%20·%20Web-42C83C?style=for-the-badge&labelColor=0D0C0C" alt="Platforms"/>

<h3>A music streaming app built with Flutter, BLoC and Clean Architecture.</h3>

<p>
  <a href="#-features">Features</a> •
  <a href="#-tech-stack">Tech Stack</a> •
  <a href="#-architecture">Architecture</a> •
  <a href="#-getting-started">Getting Started</a> •
  <a href="#-adding-your-own-music">Add Music</a> •
  <a href="#-roadmap">Roadmap</a>
</p>

</div>

<img src="docs/readme/divider.svg" width="100%" alt=""/>

## 🎧 About

**Spotify Clone** is a music player app made with Flutter. It covers the full flow of a modern music app: onboarding, a light/dark theme picker, Firebase sign-up and sign-in, a home feed, search, a full-screen player and a mini player that keeps playing while you move between tabs.

The project follows **Clean Architecture** (data → domain → presentation), with **BLoC/Cubit** for state and **get_it** for dependency injection, so each layer can be tested and replaced on its own.

<div align="center">
  <img src="docs/readme/now_playing.svg" alt="Now playing" width="640"/>
</div>

<img src="docs/readme/divider.svg" width="100%" alt=""/>

## ✨ Features

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>🔐 Authentication</h3>
      Email sign-up and sign-in with Firebase Auth. The user's full name is saved on the account, with clear error messages for common mistakes.
    </td>
    <td width="50%" valign="top">
      <h3>🌗 Light &amp; Dark Mode</h3>
      Pick a theme during onboarding or switch it any time from the Profile tab. The choice is remembered between launches with <code>hydrated_bloc</code>.
    </td>
  </tr>
  <tr>
    <td valign="top">
      <h3>🏠 Home Feed</h3>
      A <b>New Releases</b> carousel and a full <b>Playlist</b>, with loading, empty and error states, and pull-to-refresh.
    </td>
    <td valign="top">
      <h3>▶️ Song Player</h3>
      Play/pause, a seek bar you can drag, next and previous, and auto-advance to the next song. Powered by <code>just_audio</code>.
    </td>
  </tr>
  <tr>
    <td valign="top">
      <h3>🎵 Mini Player</h3>
      One shared player for the whole app, so music keeps playing across tabs. Tap the bar to reopen the full player.
    </td>
    <td valign="top">
      <h3>🔎 Search</h3>
      Search songs by title or artist as you type, and play straight from the results.
    </td>
  </tr>
  <tr>
    <td valign="top">
      <h3>💎 Premium Plans</h3>
      Individual, Duo, Family and Student plans with feature lists. Your chosen plan is saved on the device (demo only, no payments).
    </td>
    <td valign="top">
      <h3>👤 Profile</h3>
      Avatar, name and email, your current plan, a dark mode switch and sign out.
    </td>
  </tr>
</table>

<img src="docs/readme/divider.svg" width="100%" alt=""/>

## 🛠 Tech Stack

| Area | Tools |
|---|---|
| **Framework** | Flutter 3.47 · Dart 3.9 |
| **State management** | `flutter_bloc` (Cubit) · `hydrated_bloc` for saved state |
| **Dependency injection** | `get_it` |
| **Functional errors** | `dartz` (`Either<Failure, Success>`) |
| **Backend** | Firebase Core · Firebase Auth |
| **Audio** | `just_audio` |
| **UI** | Material 3 · `flutter_svg` · Satoshi font |

### 🎨 Color Palette

| | Color | Hex | Used for |
|---|---|---|---|
| <img src="https://img.shields.io/badge/-%20-42C83C?style=flat-square" alt=""/> | Primary green | `#42C83C` | Buttons, highlights, progress |
| <img src="https://img.shields.io/badge/-%20-0D0C0C?style=flat-square" alt=""/> | Dark background | `#0D0C0C` | Dark theme background |
| <img src="https://img.shields.io/badge/-%20-343434?style=flat-square" alt=""/> | Dark grey | `#343434` | Cards and surfaces in dark mode |
| <img src="https://img.shields.io/badge/-%20-BEBEBE?style=flat-square" alt=""/> | Grey | `#BEBEBE` | Secondary text |
| <img src="https://img.shields.io/badge/-%20-F2F2F2?style=flat-square" alt=""/> | Light background | `#F2F2F2` | Light theme background |

<img src="docs/readme/divider.svg" width="100%" alt=""/>

## 🏛 Architecture

Each feature is split into three layers. The UI only talks to Cubits, Cubits only talk to use cases, and only the data layer knows where the data comes from.

```mermaid
flowchart LR
    subgraph P[Presentation]
        UI[Pages & Widgets] --> C[Cubits]
    end
    subgraph D[Domain]
        UC[Use Cases] --> R[Repository<br/>interfaces]
        E[Entities]
    end
    subgraph DA[Data]
        RI[Repository<br/>implementations] --> S1[Firebase Auth<br/>service]
        RI --> S2[Local songs<br/>service]
    end
    C --> UC
    R -.implemented by.-> RI

    style P fill:#0D0C0C,stroke:#42C83C,color:#F2F2F2
    style D fill:#0D0C0C,stroke:#42C83C,color:#F2F2F2
    style DA fill:#0D0C0C,stroke:#42C83C,color:#F2F2F2
```

<details>
<summary><b>📁 Project structure</b> (click to expand)</summary>

```
lib/
├── common/                 # Shared widgets & helpers (app bar, buttons, dark mode)
├── core/
│   ├── configs/            # Theme, colors, asset paths
│   └── usecase/            # Base use case
├── data/
│   ├── models/             # JSON / request models
│   ├── repository/         # Repository implementations
│   └── sources/            # Firebase Auth & local song services
├── domain/
│   ├── entities/           # Song & user entities
│   ├── repository/         # Repository interfaces
│   └── usecases/           # Sign in, sign up, get songs, get user, sign out
├── presentation/
│   ├── splash/ intro/ choose_mode/ auth/
│   ├── root/               # Tabs + bottom navigation
│   ├── home/ search/ library/ premium/ profile/
│   └── song_player/        # Shared player Cubit, full player, mini player
├── service_locator.dart    # get_it registrations
└── main.dart
```

</details>

<img src="docs/readme/divider.svg" width="100%" alt=""/>

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.47 or newer
- Android Studio with an emulator, or a physical device
- Java 17 (needed for the Android build)
- A Firebase project with **Email/Password** sign-in enabled

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/HammasT1/spotify_clone.git
cd spotify_clone

# 2. Install packages
flutter pub get

# 3. Connect your own Firebase project (optional: the repo already has one configured)
dart pub global activate flutterfire_cli
flutterfire configure

# 4. Run
flutter run
```

> [!NOTE]
> The first Android build can take several minutes while Gradle downloads its dependencies. Later builds are much faster.

<img src="docs/readme/divider.svg" width="100%" alt=""/>

## 🎼 Adding Your Own Music

Songs are bundled with the app, so no backend is needed.

1. Put audio files in `assets/songs/` and cover images in `assets/covers/`.
2. Add an entry to `assets/data/songs.json`:

```json
{
  "id": "8",
  "title": "My Song",
  "artist": "Me",
  "duration": 180,
  "releaseDate": "2026-12-01",
  "coverUrl": "assets/covers/my_song.jpg",
  "songUrl": "assets/songs/my_song.mp3"
}
```

3. Fully restart the app (hot reload doesn't pick up new assets).

`coverUrl` and `songUrl` also accept `https://` links. The demo tracks included in `assets/songs/` are short synth tunes generated for this project.

<img src="docs/readme/divider.svg" width="100%" alt=""/>

## 🗺 Roadmap

- [x] Onboarding, theme picker and Firebase authentication
- [x] Home feed with New Releases and Playlist
- [x] Full-screen song player
- [x] Mini player with playback across screens
- [x] Bottom navigation with Search, Library, Premium and Profile
- [x] Profile page with sign out
- [ ] Favorites / Liked Songs
- [ ] Auto-login for signed-in users
- [ ] Background playback and lock-screen controls
- [ ] User playlists
- [ ] Synced lyrics
- [ ] Offline downloads
- [ ] Shuffle, repeat and queue

<img src="docs/readme/divider.svg" width="100%" alt=""/>

## 👨‍💻 Author

<div align="center">

**Muhammad Hammas Rasheed**

<a href="https://github.com/HammasT1"><img src="https://img.shields.io/badge/GitHub-HammasT1-42C83C?style=for-the-badge&logo=github&logoColor=white&labelColor=0D0C0C" alt="GitHub"/></a>

If you like this project, please give it a ⭐. It helps a lot!

<br/>

<sub>This is an educational project made to practice Flutter. It is not affiliated with or endorsed by Spotify.</sub>

</div>
