//
//  ProjectViewModel.swift
//  AeroLab
//
//  Created by Pranav on 30/09/2025.
//

import SwiftUI
import Combine

class ProjectViewModel: ObservableObject
{
    @Published var projects: [Project] =
    [
        Project(title: "Lesson 1: Basic Flight Principles", category: "Aerodynamics"),
        Project(title: "Lesson 2: Control Systems", category: "Aerodynamics"),

        Project(title: "Paper Plane Experiment", category: "Experiment"),
        Project(title: "AR Flight Lab", category: "Experiment"),

        Project(title: "Lesson 1: Basic Data Analysis", category: "Data Analysis"),
        Project(title: "Lesson 2: Forming Conclusions", category: "Data Analysis"),

        Project(title: "Lesson 1: Properties & Selection", category: "Materials"),
        Project(title: "Lesson 2: Manufacturing & Forming", category: "Materials"),

    ]
}

