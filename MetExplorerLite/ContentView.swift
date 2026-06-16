//
//  ContentView.swift
//  MetExplorerLite
//
//  Created by Kadeem Cherman on 2026-06-15.
//

import SwiftUI

struct ContentView: View {
  @StateObject private var store = MetStore()
  @State private var query = "Rhino"
  @State private var showSearch = false
    var body: some View {
        NavigationStack {
            List(store.objects) { object in
                if !object.isPublicDomain,
                let url = URL(string: object.objectURL) {
                    NavigationLink(value: url) {
                        Text(object.title)
                    }
                } else {
                    NavigationLink(value: object) {
                        WebIndicatorView(title: object.title)
                    }
                }
                
            }
            .navigationTitle("The Met Lite App🏛")
            .navigationDestination(for: URL.self) { url in
                SafariView(url: url)
            }
            .navigationDestination(for: MetObject.self) { object in
                ObjectView(object: object)
            }
        }
        .toolbar {
            Button("Search") {
                query = ""
                showSearch = true
            }
        }
        .alert("Search The Met", isPresented: $showSearch) {
            TextField("Enter Keyword", text: $query)
            
            Button("Search") {
                print("Searchiing For: \(query)")
            }
        }
    }
}

struct WebIndicatorView: View {
    let title: String
    
    var body: some View {
        HStack {
            Text(title)
            Spacer()
            Image(systemName: "safari")
        }
    }
}

#Preview {
    ContentView()
}

