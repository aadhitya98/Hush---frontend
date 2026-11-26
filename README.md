# Hush — iOS

**Discover music beyond language.**

Hush is an AI-powered cross-cultural music discovery application that helps users explore music across different languages based on their musical preferences, favorite songs, moods, and genres.

Unlike traditional music discovery experiences that primarily recommend familiar artists and languages, Hush aims to connect listeners with music that shares similar musical characteristics across cultures.

Built using SwiftUI, Hush provides a native iOS experience with personalized playlist generation and integrated YouTube video playback.

## Features

### AI-Powered Music Discovery

- Discover songs based on mood and genre.
- Generate playlists inspired by a favorite song.
- Explore music across multiple languages.
- Customize playlist size and language preferences.

### Music DNA

Each generated playlist includes a qualitative Music DNA profile describing musical characteristics such as:

- Rhythm and groove
- Energy and emotional tone
- Genre and instrumentation
- Vocal delivery
- Production style

### Multilingual Playlists

Discover music across nine supported languages:

Tamil, Hindi, English, Spanish, Korean, Turkish, Arabic, French, and Japanese.

### Integrated Music Player

- In-app YouTube video playback using WKWebView.
- Previous and next song navigation.
- Interactive playlist queue.
- Current-song highlighting.
- Song thumbnails and artist information.
- AI-generated explanations for individual recommendations.

### Native iOS Experience

- Declarative UI using SwiftUI.
- State-driven programmatic navigation.
- Asynchronous API communication.
- Loading indicators and error handling.
- Reusable UI components.
- Dark-themed interface.

## Technology Stack

| Technology | Purpose |
|---|---|
| Swift | Programming language |
| SwiftUI | Declarative user interface |
| WebKit | Embedded YouTube playback |
| URLSession | REST API communication |
| Codable | JSON encoding and decoding |
| AsyncImage | Remote image loading |
| Swift Concurrency | Asynchronous operations |
| FastAPI | Backend integration |

## Application Architecture

```text
ContentView
    |
    v
DiscoverView
    |
    v
APIService
    |
    v
FastAPI Backend
    |
    v
Generated Playlist
    |
    v
PlaylistView
    |
    v
MusicPlayerView
    |
    v
YouTubePlayerView
```

The application follows a lightweight, modular architecture that separates UI components, data models, networking, and media playback.

## Project Structure

```text
Hush/
├── HushApp.swift
├── ContentView.swift
├── Models.swift
├── APIService.swift
├── DiscoverView.swift
├── PlaylistView.swift
├── MusicPlayerView.swift
└── YouTubePlayerView.swift
```

## Key Implementation Concepts

### State-Driven Navigation

SwiftUI state bindings enable automatic navigation to the generated playlist after successful API completion.

### Asynchronous Networking

Swift's async/await and URLSession enable non-blocking communication with the recommendation backend.

### Reusable Components

Components such as DiscoveryCard and SongRow provide consistent UI styling throughout the application.

### Embedded Video Playback

WKWebView integrates the YouTube player directly into the application, allowing supported videos to play without intentionally redirecting users to an external application.

## Getting Started

### Prerequisites

- macOS
- Xcode
- iOS Simulator or physical iPhone
- iOS 17 or later
- Running Hush backend

### Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/hush-ios.git
cd hush-ios
```

Open the project in Xcode.

Configure the backend URL in APIService.swift:

```swift
private let baseURL = "http://127.0.0.1:8000"
```

For physical devices, replace localhost with the local network IP address of the machine running the backend.

Start the backend, select an iOS Simulator, and run the application using:

```text
Cmd + R
```

Local HTTP development may require appropriate App Transport Security configuration. Production deployments should use HTTPS.

## Example User Journey

1. Open Hush.
2. Select Similar to a Song.
3. Search for Billie Jean by Michael Jackson.
4. Select Tamil, Spanish, and Korean.
5. Choose a playlist size.
6. Generate a personalized playlist.
7. Explore the generated Music DNA profile.
8. Select a recommended song and play it inside Hush.

## Limitations

- Playback availability depends on YouTube embedding and regional restrictions.
- Music DNA is inferred from AI knowledge and metadata rather than direct acoustic analysis.
- Generated playlists may contain fewer songs than requested if video verification fails.

## Future Enhancements

- Persistent playlist storage
- Personalized listening history
- Favorite songs and artists
- Automatic playback progression
- User preference memory
- Recommendation feedback
- Spotify-style mini-player
- Enhanced music similarity analysis
- Cloud-based user profiles

## Author

Aadhitya Alagappan

GitHub: https://github.com/aadhitya98

