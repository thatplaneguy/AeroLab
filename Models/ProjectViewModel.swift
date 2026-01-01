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
        Project(title: "AR Flight Lab", category: "Experiment"),
        Project(title: "Lesson 1: Basic Data Analysis", category: "Data Analysis"),
        Project(title: "Lesson 2: Visualising and Analysing Data", category: "Data Analysis"),
        
        Project(title: "Foam Glider Wing Shapes", category: "Materials"),
        Project(title: "Lift vs Drag Analysis", category: "Data Analysis"),
        Project(title: "Propeller Efficiency Study", category: "Aerodynamics"),
        Project(title: "Paper Plane Experiment", category: "Experiment"),
        Project(title: "Material Strength Test", category: "Materials"),
        
        Project(title: "Foil Shape Optimization", category: "Aerodynamics"),
        Project(title: "Composite Layering Experiment", category: "Materials"),
        Project(title: "Wind Tunnel Measurements", category: "Data Analysis"),
        Project(title: "Glider Tail Design", category: "Aerodynamics"),
        Project(title: "Thermal Expansion Test", category: "Materials"),
        Project(title: "Trajectory Analysis", category: "Data Analysis")
    ]
}

