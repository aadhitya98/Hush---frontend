//
//  ContentView.swift
//  Hush
//
//  Created by Aadhitya A on 11/22/26.
//


import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.06, green: 0.06, blue: 0.10)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Hushhh")
                                .font(.largeTitle.bold())
                                .foregroundStyle(.white)

                            Text("Your music. Every language.")
                                .foregroundStyle(.gray)
                        }

                        Text("Discover Music")
                            .font(.title2.bold())
                            .foregroundStyle(.white)

                        NavigationLink {
                            DiscoverView(mode: "mood")
                        } label: {
                            DiscoveryCard(
                                title: "By Mood & Genre",
                                subtitle: "Describe your musical taste",
                                icon: "slider.horizontal.3"
                            )
                        }

                        NavigationLink {
                            DiscoverView(mode: "song")
                        } label: {
                            DiscoveryCard(
                                title: "Similar to a Song",
                                subtitle: "Find the same vibe in new languages",
                                icon: "music.note"
                            )
                        }

                        Text("How it works")
                            .font(.headline)
                            .foregroundStyle(.white)

                        Text(
                            "Choose a song or mood, select languages, " +
                            "and let Hush build your global playlist."
                        )
                        .foregroundStyle(.gray)

                        Spacer()
                    }
                    .padding()
                }
            }
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
        .tint(.purple)
    }
}

struct DiscoveryCard: View {
    let title: String
    let subtitle: String
    let icon: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .frame(width: 45, height: 45)
                .foregroundStyle(.purple)

            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.gray)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.gray)
        }
        .padding()
        .background(
            Color(red: 0.15, green: 0.14, blue: 0.21)
        )
        .clipShape(
            RoundedRectangle(cornerRadius: 16)
        )
    }
}

#Preview {
    ContentView()
}

