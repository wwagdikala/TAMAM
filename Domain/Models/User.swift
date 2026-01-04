//
//  User.swift
//  TODOApp
//
//  Created by Wagdi Kala on 29/12/2025.
//
import Foundation
import FirebaseFirestore

struct User: Identifiable {
    @DocumentID var id: String?
    var name: String
    var last: String?
    var email: String
    
    init(name: String, last: String? = nil, email: String) {
        self.name = name
        self.last = last
        self.email = email
    }
}
