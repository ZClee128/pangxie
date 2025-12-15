//
//  OrderViewModel.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import Foundation
import Combine

class OrderViewModel: ObservableObject {
    @Published var orders: [Order] = []
    
    private let storage = StorageManager.shared
    private var currentUserId: String?
    
    init() {
        // 初始化时不加载订单，等待设置用户ID
    }
    
    // 设置当前用户并加载其订单
    func setUser(userId: String?) {
        currentUserId = userId
        loadOrders()
    }
    
    func loadOrders() {
        guard let userId = currentUserId else {
            orders = []
            return
        }
        orders = storage.loadOrders(for: userId)
    }
    
    func createOrder(for giftCard: GiftCard) -> Order {
        let order = Order(giftCard: giftCard)
        orders.insert(order, at: 0) // 新订单放在最前面
        saveOrders()
        return order
    }
    
    func updateOrderStatus(orderId: String, status: OrderStatus) {
        if let index = orders.firstIndex(where: { $0.id == orderId }) {
            orders[index].status = status
            saveOrders()
        }
    }
    
    func getOrder(by id: String) -> Order? {
        return orders.first { $0.id == id }
    }
    
    var pendingOrders: [Order] {
        return orders.filter { $0.status == .pending }
    }
    
    var paidOrders: [Order] {
        return orders.filter { $0.status == .paid }
    }
    
    private func saveOrders() {
        guard let userId = currentUserId else { return }
        storage.saveOrders(orders, for: userId)
    }
}
