//
//  Models.swift
//  Hush
//
//  Created by Aadhitya A on 11/22/26.
//

import Foundation

struct Song : Identifiable, Hashable, Codable {
    let title: String
    let artist: String
    let language: String
    let videoID: String
    let thumbnailURL: String
    let reason: String
    
    var id: String {videoID}
    
    enum CodingKeys : String, CodingKey {
        case title
        case artist
        case language
        case videoID = "video_id"
        case thumbnailURL = "thumbnail_url"
        case reason
    }
    
}

struct SearchResponse: Codable {
    let songs: [Song]
}

struct Playlist: Codable {
    let title: String
    let musicDNA: String
    let songs: [Song]

    enum CodingKeys: String, CodingKey {
        case title
        case musicDNA = "music_dna"
        case songs
    }
}

struct PlaylistRequest: Codable {
    let mode: String
    let sourceTitle: String
    let sourceArtist: String
    let mood: String
    let genre: String
    let languages: [String]
    let count: Int

    enum CodingKeys: String, CodingKey {
        case mode
        case sourceTitle = "source_title"
        case sourceArtist = "source_artist"
        case mood
        case genre
        case languages
        case count
    }
}
