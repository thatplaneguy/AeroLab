//
//  SwiftUIView.swift
//  AeroLab
//
//  Created by Pranav on 01/01/2026.
//

import SwiftUI

struct ExperimentEndView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "AR Flight Lab",
            totalScreens: 7,
            currentScreenIndex: 7,
            title: "Reflection",
            showCard: true,
            onContinue: {
                path = NavigationPath()
            },
            onPrevious: {
                path.removeLast()
            },
            
        ) {
            Text("""
                This was the end of the AR Flight Lab. Think about other experiments that you can do, model, and test.
                
                Note: Since the app generates random data each time, you can always repeat the experiment from the beginning with a new set of data, as well as a new independent and dependent variables (which are also random).
                
                """)
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(Color.colorGunMetal)
                .multilineTextAlignment(.leading)
                .lineSpacing(5)
                .padding(.vertical, 5)
        }
		.onAppear {
			BadgeManager.shared.unlockBadge(withTitle: "Completed First Experiment")
		}
    }
}

#Preview {
    NavigationStack {
        ExperimentEndView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
