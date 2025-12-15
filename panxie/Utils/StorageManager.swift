//
//  StorageManager.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import Foundation

class StorageManager {
    static let shared = StorageManager()
    private let defaults = UserDefaults.standard
    
    private let userKey = "current_user"
    
    // MARK: - Orders (按用户ID存储)
    private func ordersKey(for userId: String) -> String {
        return "orders_\(userId)"
    }
    
    func saveOrders(_ orders: [Order], for userId: String) {
        if let encoded = try? JSONEncoder().encode(orders) {
            defaults.set(encoded, forKey: ordersKey(for: userId))
        }
    }
    
    func loadOrders(for userId: String) -> [Order] {
        guard let data = defaults.data(forKey: ordersKey(for: userId)),
              let orders = try? JSONDecoder().decode([Order].self, from: data) else {
            return []
        }
        return orders
    }
    
    func clearOrders(for userId: String) {
        defaults.removeObject(forKey: ordersKey(for: userId))
    }
    
    // MARK: - User
    func saveUser(_ user: User) {
        if let encoded = try? JSONEncoder().encode(user) {
            defaults.set(encoded, forKey: userKey)
        }
    }
    
    func loadUser() -> User? {
        guard let data = defaults.data(forKey: userKey),
              let user = try? JSONDecoder().decode(User.self, from: data) else {
            return nil
        }
        return user
    }
    
    func clearUser() {
        defaults.removeObject(forKey: userKey)
    }
    
    // MARK: - Clear All Data
    func clearAllData(for userId: String) {
        clearOrders(for: userId)
        clearUser()
    }
}
