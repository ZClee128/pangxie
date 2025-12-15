//
//  AuthViewModel.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import Foundation
import Combine

class AuthViewModel: ObservableObject {
    @Published var currentUser: User?
    @Published var isLoggedIn: Bool = false
    @Published var errorMessage: String?
    
    private let storage = StorageManager.shared
    
    init() {
        loadUser()
    }
    
    func loadUser() {
        if let user = storage.loadUser() {
            self.currentUser = user
            self.isLoggedIn = true
        }
    }
    
    func login(email: String, password: String) -> Bool {
        // 模拟登录验证
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "邮箱和密码不能为空"
            return false
        }
        
        guard email.contains("@") else {
            errorMessage = "请输入有效的邮箱地址"
            return false
        }
        
        // 测试账号验证
        if email == "test@test.com" && password == "123456" {
            let user = User(email: email, name: "测试用户")
            currentUser = user
            isLoggedIn = true
            storage.saveUser(user)
            errorMessage = nil
            return true
        }
        
        // 其他邮箱也允许登录（演示用）
        let user = User(email: email)
        currentUser = user
        isLoggedIn = true
        storage.saveUser(user)
        errorMessage = nil
        
        return true
    }
    
    func logout() {
        currentUser = nil
        isLoggedIn = false
        storage.clearUser()
    }
    
    func deleteAccount() {
        if let userId = currentUser?.id {
            storage.clearAllData(for: userId)
        }
        currentUser = nil
        isLoggedIn = false
    }
}
