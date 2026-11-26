//
//  YouTubePlayerView.swift
//  Hush
//
//  Created by Aadhitya A on 11/22/26.
//

import SwiftUI
import WebKit

struct YouTubePlayerView: UIViewRepresentable {

    let videoID: String

    func makeUIView(context: Context) -> WKWebView {

        let configuration = WKWebViewConfiguration()

        configuration.allowsInlineMediaPlayback = true

        configuration.mediaTypesRequiringUserActionForPlayback = []

        let webView = WKWebView(
            frame: .zero,
            configuration: configuration
        )

        webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false

        webView.scrollView.panGestureRecognizer.isEnabled = false

        webView.isOpaque = false
        webView.backgroundColor = .black

        return webView
    }

    func updateUIView(
        _ webView: WKWebView,
        context: Context
    ) {

        guard context.coordinator.currentVideoID != videoID else {
            return
        }

        context.coordinator.currentVideoID = videoID

        let appID = Bundle.main.bundleIdentifier ?? "com.hush.app"

        let origin = "https://\(appID)"

        let html = """
        <!DOCTYPE html>
        <html>
        <head>
            <meta name="viewport"
                content="width=device-width,
                initial-scale=1.0">

            <meta name="referrer"
                content="strict-origin-when-cross-origin">

            <style>
                html, body {
                    margin: 0;
                    padding: 0;
                    width: 100%;
                    height: 100%;
                    overflow: hidden;
                    background-color: black;
                }

                iframe {
                    width: 100%;
                    height: 100%;
                    border: 0;
                }
            </style>
        </head>

        <body>
            <iframe
                src="https://www.youtube.com/embed/\(videoID)?playsinline=1&autoplay=0"
                allow="accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture"
                allowfullscreen>
            </iframe>
        </body>
        </html>
        """

        webView.loadHTMLString(
            html,
            baseURL: URL(string: origin)
        )
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    class Coordinator {
        var currentVideoID: String?
    }
}
