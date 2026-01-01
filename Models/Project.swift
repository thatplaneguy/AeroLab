//
//  Project.swift
//  AeroLab
//
//  Created by Pranav on 30/09/2025.
//

import SwiftUI
import Combine

class Project: ObservableObject, Identifiable, Hashable {
    let id = UUID()
    let title: String
    let category: String
    
    @Published var progress: Double
    @Published var status: String
    
    init(title: String, category: String, progress: Double = 0.0, status: String = "Not Started") {
        self.title = title
        self.category = category
        self.progress = progress
        self.status = status
    }
    
    static func == (lhs: Project, rhs: Project) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
