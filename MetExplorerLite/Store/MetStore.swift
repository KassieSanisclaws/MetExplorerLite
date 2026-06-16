//
//  MetStore.swift
//  MetExplorerLite
//
//  Created by Kadeem Cherman on 2026-06-15.
//

import Foundation
internal import Combine

final class MetStore: ObservableObject {
    @Published var objects: [MetObject] = []
    
    init() {
        createDevData()
    }
    
    func createDevData() {
    objects = [
        MetObject(
                   objectID: 1,
                   title: "Rhino Figure",
                   objectURL: "https://www.metmuseum.org/art/collection/search/1",
                   primaryImageSmall: "https://images.metmuseum.org/CRDImages/an/web-large/DP123456.jpg",
                   isPublicDomain: true
                 ),
        MetObject(
                   objectID: 2,
                   title: "Terracotta Oil Lamp",
                   objectURL: "https://www.metmuseum.org/art/collection/search/2",
                   primaryImageSmall: "",
                   isPublicDomain: false
                 
                 ),
        MetObject(
                   objectID: 3,
                   title: "Ancient Vase",
                   objectURL: "https://www.metmuseum.org/art/collection/search/3",
                   primaryImageSmall: "",
                   isPublicDomain: true
                 ),
         ]
    }
}
