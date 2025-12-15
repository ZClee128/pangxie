//
//  PrivacyPolicyView.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import SwiftUI
import WebKit

struct PrivacyPolicyView: View {
    private let privacyUrl = "https://www.privacypolicies.com/live/d9d97b24-3e45-4b84-888d-02d0fecc4b1e"
    
    var body: some View {
        WebView(url: URL(string: privacyUrl)!)
            .background(Color.creamBg.ignoresSafeArea())
            .navigationTitle("隐私政策")
            .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - WebView Component
struct WebView: UIViewRepresentable {
    let url: URL
    
    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        uiView.load(request)
    }
}

#Preview {
    NavigationView {
        PrivacyPolicyView()
    }
}
