//
//  Developers.swift
//  DetailedPokedexAPI
//
//  Created by DUGGINS, LUKE B. on 4/27/26.
//

import SwiftUI

enum Developers: String, CaseIterable, Identifiable {
    var id: Developers {self}
    
    // Raw string values
    case LeadDev = "Luke Duggins"
    case Dev1 = "Developer 1"
    case Dev2 = "Developer 2"
    
    // Images
    var Image: ImageResource {
        switch self {
        case .LeadDev:
                .leadDev
        case .Dev1:
                .dev1
        case .Dev2:
                .dev2
        }
    }
}
