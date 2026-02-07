//
//  LogModel.swift
//  AeroLab
//
//  Created by Pranav on 30/01/2026.
//

import SwiftUI

struct LogModel: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Forming Conclusions",
            totalScreens: 6,
            currentScreenIndex: 4,
            title: "Modelling with Logs",
            showCard: true,
            onContinue: {
                path.append("PMCCView")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
                Whilst not all relationships are linear or quadratic, we can make them linear. By using logarithms we can transform curved relationships into straight lines, making trends easier to identify. Plotting log(y) vs x can be used when there is an exponential growth, or log(y) vs log(x) for power law relationships. 
                
                This is not modifying the original data as we are simply changing the axes rather than the actual data.
                """)
            .font(.system(size: 16, weight: .medium))
            .foregroundStyle(Color.colorGunMetal)
            .multilineTextAlignment(.leading)
            .lineSpacing(5)
            .padding(.vertical, 5)
        }
    }
}

#Preview {
    NavigationStack {
        LogModel(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
