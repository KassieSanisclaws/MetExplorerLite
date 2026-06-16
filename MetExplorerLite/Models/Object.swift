//
//  Object.swift
//  MetExplorerLite
//
//  Created by Kadeem Cherman on 2026-06-15.
//

import Foundation

struct MetObject: Identifiable, Hashable {
    let id = UUID()
    let objectID: Int
    let title: String
    let objectURL: String
    let primaryImageSmall: String
    let isPublicDomain: Bool
}
