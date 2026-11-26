//
//  PlaylistView.swift
//  Hush
//
//  Created by Aadhitya A on 11/22/26.
//

import Foundation

import SwiftUI

struct SongRow: View {
    let song: Song

    var body: some View {
        HStack(spacing: 12) {

            AsyncImage(
                url: URL(string: song.thumbnailURL)
            ) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Image(systemName: "music.note")
                    .frame(width: 56, height: 56)
                    .background(.gray.opacity(0.2))
            }
            .frame(width: 56, height: 56)
            .clipped()
            .clipShape(
                RoundedRectangle(cornerRadius: 8)
            )

            VStack(alignment: .leading, spacing: 5) {
                Text(song.title)
                    .font(.subheadline.bold())
                    .lineLimit(2)

                Text(song.artist)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                Text(song.language)
                    .font(.caption2)
                    .foregroundStyle(.purple)
            }

            Spacer()

            Image(systemName: "play.circle.fill")
                .font(.title2)
                .foregroundStyle(.purple)
        }
        .padding(.vertical, 5)
    }
}

struct PlaylistView: View {

    let playlist: Playlist

    var body: some View {

        ScrollView(.vertical, showsIndicators: true) {

            VStack(alignment: .leading, spacing: 24) {

                VStack(alignment: .leading, spacing: 12) {

                    Image(systemName: "waveform")
                        .font(.system(size: 50))
                        .foregroundStyle(.purple)

                    Text(playlist.title)
                        .font(.title2.bold())

                    Text(playlist.musicDNA)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text("\(playlist.songs.count) songs")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.gray.opacity(0.15))
                )

                Text("YOUR RECOMMENDATIONS")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                LazyVStack(spacing: 0) {

                    ForEach(
                        Array(playlist.songs.enumerated()),
                        id: \.element.id
                    ) { index, song in

                        NavigationLink {

                            MusicPlayerView(
                                playlist: playlist,
                                startIndex: index
                            )

                        } label: {

                            SongRow(song: song)
                                .padding(12)
                        }
                        .buttonStyle(.plain)

                        if index < playlist.songs.count - 1 {

                            Divider()
                                .padding(.leading, 80)
                        }
                    }
                }
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.gray.opacity(0.15))
                )
            }
            .padding(20)
        }
        .navigationTitle("Your Playlist")
        .navigationBarTitleDisplayMode(.inline)
    }
}


