//
//  User.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import Foundation

struct User: Identifiable, Codable, Equatable {
    let id: String
    let email: String
    let name: String
    
    init(id: String = UUID().uuidString, email: String, name: String? = nil) {
        self.id = id
        self.email = email
        self.name = name ?? email.components(separatedBy: "@").first ?? "用户"
    }
}
