//
//  GiftCard.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import Foundation

struct GiftCard: Identifiable, Codable {
    let id: String
    let name: String
    let price: Double
    let imageName: String
    let description: String
    let crabCount: String
    let specs: String
    
    init(id: String = UUID().uuidString, name: String, price: Double, imageName: String, description: String, crabCount: String, specs: String) {
        self.id = id
        self.name = name
        self.price = price
        self.imageName = imageName
        self.description = description
        self.crabCount = crabCount
        self.specs = specs
    }
}
