//
//  Contact.swift
//  TODOApp
//
//  Created by Wagdi Kala on 04/01/2026.
//
import Foundation
import FirebaseFirestore

struct Contact: Identifiable, Codable {
    @DocumentID var id: String?
    var name: String
    
    init(name: String) {
        self.name = name
    }
}
