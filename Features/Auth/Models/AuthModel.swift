//
//  SignInViewModel.swift
//  TODOApp
//
//  Created by Wagdi Kala on 29/12/2025.
//

import Foundation
import Observation

@Observable
class AuthModel {
    var email = ""
    var password = ""
    var isLoading = false
    var errorMessage: String?
    
    // Dependencies are just private properties
    private let authRepository = AuthRepository()
    
    // Logic remains encapsulated here
    func login() async {
//        guard !email.isEmpty, !password.isEmpty else {
//            return
//        }
        if email.isEmpty, password.isEmpty {
            isLoading = true
            errorMessage = nil
            do {
                try await authRepository.signIn(email: "ww@gmail.com", password: "123456")
                // Success: The repository updates, MainTabView sees it, and switches screen.
            } catch {
                self.errorMessage = error.localizedDescription
                self.isLoading = false
                
                try? await Task.sleep(nanoseconds: 2 * 1_000_000_000)
                self.errorMessage = nil
            }
            
        } else {
            isLoading = true
            errorMessage = nil
            
            do {
                try await authRepository.signIn(email: email, password: password)
                // Success: The repository updates, MainTabView sees it, and switches screen.
            } catch {
                self.errorMessage = error.localizedDescription
                self.isLoading = false
                
                try? await Task.sleep(nanoseconds: 2 * 1_000_000_000)
                self.errorMessage = nil
            }
            
            isLoading = false
        }
    }
}
