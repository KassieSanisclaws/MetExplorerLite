//
//  SafariView.swift
//  MetExplorerLite
//
//  Created by Kadeem Cherman on 2026-06-15.
//

import SwiftUI
import SafariServices

struct SafariView: UIViewControllerRepresentable {
    let url: URL
    
    func makeUIViewController(context: Context) -> SFSafariViewController {
          SFSafariViewController(url: url)
        }
    func updateUIViewController(_ uiViewController: SFSafariViewController, context: Context) {}
}

//#Preview {
//    SafariView(url)
//}
