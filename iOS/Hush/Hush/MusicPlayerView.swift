//
//  MusicPlayerView.swift
//  Hush
//
//  Created by Aadhitya A on 11/24/26.
//

import SwiftUI

struct MusicPlayerView: View {

    let playlist: Playlist
    let startIndex: Int

    @State private var currentIndex: Int

    init(playlist: Playlist, startIndex: Int) {

        self.playlist = playlist
        self.startIndex = startIndex

        _currentIndex = State(initialValue: startIndex)
    }

    private var currentSong: Song {
        playlist.songs[currentIndex]
    }

    var body: some View {

        ScrollView(.vertical, showsIndicators: true) {

            VStack(alignment: .leading, spacing: 24) {

                headerSection

                playerSection

                songDetailsSection

                playbackControls

                recommendationSection

                Divider()

                queueSection
            }
            .padding(20)
            .frame(maxWidth: .infinity)
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
        .scrollDisabled(false)
        .navigationTitle("Now Playing")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var headerSection: some View {

        VStack(spacing: 8) {

            Text("NOW PLAYING")
                .font(.caption.bold())
                .foregroundStyle(.secondary)

            Text(playlist.title)
                .font(.headline)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }


    private var playerSection: some View {

        YouTubePlayerView(
            videoID: currentSong.videoID
        )
        .aspectRatio(16.0 / 9.0, contentMode: .fit)
        .frame(maxWidth: .infinity)
        .background(Color.black)
        .clipShape(
            RoundedRectangle(cornerRadius: 16)
        )
        .id(currentSong.videoID)
    }


    private var songDetailsSection: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text(currentSong.title)
                .font(.title2.bold())

            Text(currentSong.artist)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(currentSong.language)
                .font(.caption.bold())
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.purple.opacity(0.15))
                .clipShape(Capsule())
        }
    }


    private var playbackControls: some View {

        HStack(spacing: 50) {

            Button {
                if currentIndex > 0 {
                    currentIndex -= 1
                }
            } label: {
                Image(systemName: "backward.end.fill")
                    .font(.system(size: 30))
            }
            .disabled(currentIndex == 0)

            Text(
                "\(currentIndex + 1) / \(playlist.songs.count)"
            )
            .font(.subheadline)
            .foregroundStyle(.secondary)

            Button {
                if currentIndex < playlist.songs.count - 1 {
                    currentIndex += 1
                }
            } label: {
                Image(systemName: "forward.end.fill")
                    .font(.system(size: 30))
            }
            .disabled(
                currentIndex == playlist.songs.count - 1
            )
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
    }


    private var recommendationSection: some View {

        VStack(alignment: .leading, spacing: 12) {

            Label(
                "Why this song?",
                systemImage: "sparkles"
            )
            .font(.headline)
            .foregroundStyle(.purple)

            Text(currentSong.reason)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineSpacing(5)
                .fixedSize(
                    horizontal: false,
                    vertical: true
                )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.purple.opacity(0.08))
        )
    }


    private var queueSection: some View {

        VStack(alignment: .leading, spacing: 16) {

            Text("Up Next")
                .font(.title2.bold())

            ForEach(
                Array(playlist.songs.enumerated()),
                id: \.offset
            ) { index, song in

                Button {

                    currentIndex = index

                } label: {

                    HStack(spacing: 12) {

                        AsyncImage(
                            url: URL(string: song.thumbnailURL)
                        ) { image in

                            image
                                .resizable()
                                .scaledToFill()

                        } placeholder: {

                            Color.gray.opacity(0.2)
                        }
                        .frame(width: 60, height: 60)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 8)
                        )

                        VStack(
                            alignment: .leading,
                            spacing: 5
                        ) {

                            Text(song.title)
                                .font(.subheadline.bold())
                                .foregroundStyle(.primary)

                            Text(song.artist)
                                .font(.caption)
                                .foregroundStyle(.secondary)

                            Text(song.language)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        if index == currentIndex {

                            Image(systemName: "waveform")
                                .foregroundStyle(.purple)

                        } else {

                            Image(systemName: "play.circle")
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(10)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(
                                index == currentIndex
                                ? Color.purple.opacity(0.12)
                                : Color.gray.opacity(0.05)
                            )
                    )
                }
                .buttonStyle(.plain)
            }
        }
    }
}
