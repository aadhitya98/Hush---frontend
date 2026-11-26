//
//  APIService.swift
//  Hush
//
//  Created by Aadhitya A on 11/22/26.
//

import Foundation

enum APIError: LocalizedError {
    case invalidResponse
    case server(String)
    
    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "Invalid Response from the server"
            
        case .server(let message):
            return message
        }
    }
}

final class APIService {
    static let shared = APIService();
    
    
    private let baseUrl = "http://127.0.0.1:8000"
    
    private init() {
        
    }
    
    private func send<T: Decodable>(_ request: URLRequest) async throws -> T {
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let http = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard (200...299).contains(http.statusCode) else {
            let message = String(data: data, encoding: .utf8) ?? "Unknown Server Error"
            
            throw APIError.server(message)
            
        }
        
        return try JSONDecoder().decode(T.self, from: data)
    }
    
    func searchSongs(_ query: String) async throws -> [Song] {
        var components = URLComponents(
                    string: "\(baseUrl)/songs/search"
                )!
        
        components.queryItems = [
            URLQueryItem(name: "q", value: query)
        ]
        
        let request = URLRequest(url: components.url!)
        
        let result: SearchResponse = try await send(request)
        
        return result.songs
        
    }
    
    func generatePlaylist(_ input: PlaylistRequest) async throws -> Playlist {
        let url = URL(string: "\(baseUrl)/playlists/generate")!
        
        var request = URLRequest(url: url)
        
        request.httpMethod = "POST"
        
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        request.httpBody = try JSONEncoder().encode(input)
        
        return try await send(request)
        
        
    }
}
