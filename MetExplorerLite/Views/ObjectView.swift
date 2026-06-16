//
//  ObjectView.swift
//  MetExplorerLite
//
//  Created by Kadeem Cherman on 2026-06-15.
//

import SwiftUI

struct ObjectView: View {
  let object: MetObject
    
    var body: some View {
        VStack(spacing: 20) {
            Text(object.title)
                .font(.title)
            
            if object.isPublicDomain,
               let url = URL(string: object.primaryImageSmall),
               !object.primaryImageSmall.isEmpty {
                     AsyncImage(url: url) { image in
                         image
                             .resizable()
                             .scaledToFit()
                     } placeholder: {
                         ProgressView("Loading Image...")
                     }
                     .frame(maxHeight: 300)
            } else {
                Text("Image not in public domain")
                    .foregroundStyle(.secondary)
            }
            
            if let url = URL(string: object.objectURL) {
                Link("Open In Browser", destination: url)
            }
          Spacer()
        }
        .padding()
    }
}

#Preview {
    ObjectView(
        object: MetStore().objects[0]
    )
}
