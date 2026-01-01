//
//  ProjectView.swift
//  AeroLab
//
//  Created by Pranav on 29/09/2025.
//

import SwiftUI

let categoryColors: [String: Color] =
[
    "Aerodynamics": Color.colorBlue,
    "Materials": Color.colorBeige,
    "Data Analysis": Color.colorYellow,
    "Experiment": Color.colorSage,
    "All": Color.colorPeach
]

let textCategoryColors: [String: Color] =
[
    "Aerodynamics": Color.colorDarkBlue,
    "Materials": Color.colorDarkBeige,
    "Data Analysis": Color.colorDarkYellow,
    "Experiment": Color.colorDarkSage,
    "All": Color.colorDarkBlue
]


struct ProjectView: View
{
    @StateObject private var viewModel = ProjectViewModel()
    @State private var searchText = ""
    @State private var selectedCategory = "All"
    @State private var path = NavigationPath()
    
    let categories = ["All", "Aerodynamics", "Materials", "Data Analysis", "Experiment"]
    
    var filteredProjects: [Project]
    {
        viewModel.projects.filter
        { project in
            (selectedCategory == "All" || project.category == selectedCategory) &&
            (searchText.isEmpty || project.title.lowercased().contains(searchText.lowercased()))
        }
    }
    
    var body: some View
    {
        NavigationStack(path: $path)
        {
            VStack
            {
                ScrollView(.horizontal, showsIndicators: false)
                {
                    HStack
                    {
                        ForEach(categories, id: \.self)
                        { category in
                            Text(category)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(selectedCategory == category ? categoryColors[category] : Color.gray.opacity(0.2))
                                .foregroundColor(selectedCategory == category ? textCategoryColors[category] : Color.colorGunMetal)
                                .bold()
                                .cornerRadius(12)
                                .onTapGesture
                                {
                                    let generator = UIImpactFeedbackGenerator(style: .light)
                                    generator.impactOccurred()
                                    
                                    withAnimation(.easeInOut)
                                    {
                                        selectedCategory = category
                                    }
                                }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.top)
                
                TextField("Search projects...", text: $searchText)
                    .textFieldStyle(PlainTextFieldStyle())
                    .padding(.vertical, 14)
                    .padding(.horizontal, 16)
                    .background(
                        Capsule()
                            .fill(Color.colorGray)
                            .shadow(color: Color.black.opacity(0.1), radius: 6, x: 0, y: 4)
                    )
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                
                ScrollView
                {
                    LazyVStack(spacing: 16)
                    {
                        ForEach(filteredProjects)
                        {
                            project in
                            
                            NavigationLink(value: project)
                            {
                                ProjectCard(project: project)
                                    .padding(.horizontal)
                                    .transition(.move(edge: .bottom).combined(with: .opacity))
                                    .contentShape(Rectangle()) // ensures entire card is tappable
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.top)
                }
                .animation(.easeInOut, value: searchText)
            }
            .padding(.top, 10)
            
            .navigationDestination(for: Project.self)
            { project in
                LessonControllerView(lessonName: project.title, project: project, path: $path)
            }
        }
        .environmentObject(ProgressManager.shared)
    }
}

struct ProjectCard: View
{
    @ObservedObject var project: Project
    @EnvironmentObject var progressManager: ProgressManager
    
    var body: some View
    {
        VStack(alignment: .leading, spacing: 12)
        {
            HStack {
                Text(project.title)
                    .font(.headline)
                Spacer()
                Text(project.category)
                    .font(.caption)
                    .bold()
                    .padding(6)
                    .foregroundStyle(textCategoryColors[project.category] ?? Color.gray)
                    .background(categoryColors[project.category] ?? Color.black)
                    .cornerRadius(8)
            }
            
            Text(lessonStatus(for: project))
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            ProgressView(value: progressManager.progress(for: project.title))
                .tint(Color.colorPeach)
                .frame(height: 8)
                .clipShape(RoundedRectangle(cornerRadius: 4))
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.colorWhite)
                .shadow(color: Color.black.opacity(0.1), radius: 6, x: 0, y: 4)
        )
    }
    
    func lessonStatus(for project: Project) -> String {
        let progress = ProgressManager.shared.progress(for: project.title)
        
        switch progress {
        case 0:
            return "Not Started"
        case 1:
            return "Complete"
        default:
            return "In Progress"
        }
    }

}

