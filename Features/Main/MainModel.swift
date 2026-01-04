//
//  MainViewModel.swift
//  TODOApp
//
//  Created by Wagdi Kala on 29/12/2025.
//

import Foundation
import Observation
import SwiftUI

@Observable
class MainModel {
    // 1. Owns the dependencies
    var authRepository = AuthRepository()
    var todoRepository = FirebaseTodoRepository()
    var contactsRepository = FirebaseContactRepository()
    var ledgerRepository = FirebaseLedgerRepository()
    
    var isLoading = true
    
    var isUserLoggedIn: Bool {
        return authRepository.user != nil
    }
    
    init() {
        Task {
            // We use 'await' to pause execution here until the minimum time has passed.
            // 2 * 1_000_000_000 nanoseconds = 2 Seconds
            
            // We run the delay and the readiness check in parallel (conceptually),
            // but since authRepository starts listening in its own init,
            // we just need to enforce the visual delay here.
            
            try? await Task.sleep(nanoseconds: 2 * 1_000_000_000)
            
            // OPTIONAL: If you want to be 100% safe that Firebase is also ready
            // (in case user has 2G internet and it takes > 2 seconds),
            // you can loop/wait until authRepository.isReady is true.
            while !authRepository.isReady {
                try? await Task.sleep(nanoseconds: 0_100_000_000) // Check every 0.1s
            }
            
            // Main Thread Update: Unlock the App
            await MainActor.run {
                withAnimation {
                    self.isLoading = false
                }
            }
        }
    }
    
    func logout() {
        try? authRepository.signOut()
    }
}
