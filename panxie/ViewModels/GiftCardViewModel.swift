//
//  GiftCardViewModel.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import Foundation
import Combine

class GiftCardViewModel: ObservableObject {
    @Published var giftCards: [GiftCard] = []
    
    init() {
        loadGiftCards()
    }
    
    func loadGiftCards() {
        giftCards = MockData.giftCards
    }
    
    func getGiftCard(by id: String) -> GiftCard? {
        return giftCards.first { $0.id == id }
    }
}
