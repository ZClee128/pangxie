//
//  Order.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import Foundation

enum OrderStatus: String, Codable {
    case pending = "待支付"
    case paid = "已支付"
    case completed = "已完成"
}

struct Order: Identifiable, Codable {
    let id: String
    let giftCard: GiftCard
    var status: OrderStatus
    let createdAt: Date
    
    init(id: String = UUID().uuidString, giftCard: GiftCard, status: OrderStatus = .pending, createdAt: Date = Date()) {
        self.id = id
        self.giftCard = giftCard
        self.status = status
        self.createdAt = createdAt
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        return formatter.string(from: createdAt)
    }
    
    var qrCodeString: String {
        return "ORDER:\(id)|AMOUNT:\(giftCard.price)|TIME:\(createdAt.timeIntervalSince1970)"
    }
}
