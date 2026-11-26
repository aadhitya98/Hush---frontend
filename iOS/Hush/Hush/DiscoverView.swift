
//
//  DiscoverView.swift
//  Hush
//
//  Created by Aadhitya A on 11/22/26.
//

import SwiftUI

struct DiscoverView: View {

    let mode: String

    @State private var searchText = ""
    @State private var searchResults: [Song] = []
    @State private var selectedSong: Song?

    @State private var mood = "Romantic"
    @State private var genre = "Pop"

    @State private var selectedLanguages: Set<String> = [
        "Tamil", "Spanish", "Korean"
    ]

    @State private var playlistSize = 9
    @State private var playlist: Playlist?

    @State private var showPlaylist = false

    @State private var isSearching = false
    @State private var isGenerating = false
    @State private var errorMessage: String?

    private let languages = [
        "Tamil", "Hindi", "Spanish",
        "Korean", "Turkish", "Arabic",
        "French", "Japanese", "English"
    ]

    private let moods = [
        "Romantic", "Energetic", "Sad",
        "Relaxed", "Happy", "Melancholic"
    ]

    private let genres = [
        "Pop", "R&B", "Rock",
        "Indie", "Hip-Hop", "Acoustic",
        "Dance", "Melodic"
    ]

    private var orderedLanguages: [String] {
        languages.filter {
            selectedLanguages.contains($0)
        }
    }



    var body: some View {

        ScrollView(.vertical, showsIndicators: true) {

            VStack(alignment: .leading, spacing: 22) {

                Text(
                    mode == "song"
                    ? "Find Similar Songs"
                    : "Discover by Mood"
                )
                .font(.title.bold())

                if mode == "song" {

                    songSearchSection

                } else {

                    moodSection
                }

                languageSection

                VStack(alignment: .leading) {

                    Text("Playlist size: \(playlistSize)")
                        .font(.headline)

                    Stepper(
                        "Number of songs",
                        value: $playlistSize,
                        in: 3...20,
                        step: 1
                    )
                }

                if let errorMessage {

                    Text(errorMessage)
                        .foregroundStyle(.red)
                        .font(.caption)
                }
            }
            .padding()
        }

        .safeAreaInset(edge: .bottom, spacing: 0) {

            generateButton
                .padding(.horizontal)
                .padding(.vertical, 12)
                .background(.background)
        }

        .navigationTitle("Discover")
        .navigationBarTitleDisplayMode(.inline)

        .navigationDestination(isPresented: $showPlaylist) {

            if let playlist = playlist {

                PlaylistView(playlist: playlist)
            }
        }
    }
    
    private var generateButton: some View {

        Button {

            Task {
                await generate()
            }

        } label: {

            HStack {

                if isGenerating {

                    ProgressView()
                        .tint(.white)

                } else {

                    Image(systemName: "sparkles")
                }

                Text(
                    isGenerating
                    ? "Generating..."
                    : "Generate Hush Playlist"
                )
            }
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding()
            .background(.purple)
            .foregroundStyle(.white)
            .clipShape(
                RoundedRectangle(cornerRadius: 12)
            )
        }
        .disabled(
            isGenerating ||
            isSearching ||
            selectedLanguages.isEmpty ||
            (mode == "song" && selectedSong == nil)
        )
    }


    private var songSearchSection: some View {

        VStack(alignment: .leading, spacing: 12) {

            Text("Search for a song")
                .font(.headline)

            HStack {

                TextField(
                    "Billie Jean - Michael Jackson",
                    text: $searchText
                )
                .textFieldStyle(.roundedBorder)
                .autocorrectionDisabled()

                Button("Search") {
                    Task {
                        await search()
                    }
                }
                .disabled(
                    searchText.isEmpty ||
                    isSearching ||
                    isGenerating
                )
            }

            if isSearching {
                ProgressView("Searching YouTube...")
            }

            if let selectedSong {
                Label(
                    "Selected: \(selectedSong.title)",
                    systemImage: "checkmark.circle.fill"
                )
                .foregroundStyle(.green)
                .font(.caption)
            }

            ForEach(searchResults) { song in

                Button {
                    selectedSong = song
                    searchResults = []
                    playlist = nil

                    showPlaylist = false

                } label: {
                    SongRow(song: song)
                }
                .buttonStyle(.plain)
                .disabled(isGenerating)
            }
        }
    }


    private var moodSection: some View {

        VStack(alignment: .leading, spacing: 14) {

            Text("Mood")
                .font(.headline)

            Picker("Mood", selection: $mood) {
                ForEach(moods, id: \.self) {
                    Text($0)
                }
            }
            .pickerStyle(.menu)

            Text("Genre")
                .font(.headline)

            Picker("Genre", selection: $genre) {
                ForEach(genres, id: \.self) {
                    Text($0)
                }
            }
            .pickerStyle(.menu)
        }
    }


    private var languageSection: some View {

        VStack(alignment: .leading, spacing: 12) {

            Text("Select languages")
                .font(.headline)

            ForEach(languages, id: \.self) { language in

                Toggle(
                    language,
                    isOn: Binding(
                        get: {
                            selectedLanguages.contains(language)
                        },
                        set: { enabled in

                            if enabled {
                                selectedLanguages.insert(language)
                            } else {
                                selectedLanguages.remove(language)
                            }
                        }
                    )
                )
                .tint(.purple)
            }
        }
    }


    @MainActor
    private func search() async {

        isSearching = true
        errorMessage = nil
        selectedSong = nil
        playlist = nil

        showPlaylist = false

        defer {
            isSearching = false
        }

        do {

            searchResults = try await
                APIService.shared.searchSongs(searchText)

            print("Search results: \(searchResults.count)")

        } catch {

            print("Search error: \(error)")
            errorMessage = error.localizedDescription
        }
    }

    @MainActor
    private func generate() async {

        isGenerating = true
        errorMessage = nil
        playlist = nil

        // NEW: Reset navigation before generation
        showPlaylist = false

        defer {
            isGenerating = false
        }

        let request = PlaylistRequest(
            mode: mode,
            sourceTitle: selectedSong?.title ?? "",
            sourceArtist: selectedSong?.artist ?? "",
            mood: mood,
            genre: genre,
            languages: orderedLanguages,
            count: playlistSize
        )

        do {

            let result = try await
                APIService.shared.generatePlaylist(request)

            // NEW: Debugging statements
            print("Playlist title: \(result.title)")
            print("Music DNA: \(result.musicDNA)")
            print("Songs received: \(result.songs.count)")

            if result.songs.isEmpty {

                errorMessage =
                    "No verified songs found. Try again."

            } else {

                playlist = result

                // NEW: Automatically navigate
                showPlaylist = true

                print("Navigating to PlaylistView")
            }

        } catch {

            // NEW: Print detailed error
            print("Generation error: \(error)")

            errorMessage = error.localizedDescription
        }
    }
}
