//
//  LessonRegistry.swift
//  AeroLab
//
//  Created by Pranav on 15/02/2026.
//


import SwiftUI

typealias LessonBuilder = (Project, Binding<NavigationPath>) -> AnyView

@MainActor
struct LessonRegistry {

    static let lessons: [String: LessonBuilder] = [

        "Lesson 1: Basic Flight Principles": { project, path in
            AnyView(FlightView(project: project, path: path))
        },

        "Lesson 2: Control Systems": { project, path in
            AnyView(AxesView(project: project, path: path))
        },

        "Lesson 1: Basic Data Analysis": { project, path in
            AnyView(DataView(project: project, path: path))
        },

        "Lesson 2: Forming Conclusions": { project, path in
            AnyView(RawDataView(project: project, path: path))
        },

        "Lesson 1: Properties & Selection": { project, path in
            AnyView(DensityView(project: project, path: path))
        },

        "Lesson 2: Manufacturing & Forming": { project, path in
            AnyView(ManufacturingView(project: project, path: path))
        },

        "AR Flight Lab": { project, path in
            AnyView(
                IntroView(project: project, path: path)
                    .onAppear {
                        BadgeManager.shared.unlockBadge(withTitle: "Started First Experiment")
                    }
            )
        },

        "Paper Plane Experiment": { project, path in
            AnyView(
                Introduction(project: project, path: path)
                    .onAppear {
                        BadgeManager.shared.unlockBadge(withTitle: "Started First Experiment")
                    }
            )
        }
    ]
}
