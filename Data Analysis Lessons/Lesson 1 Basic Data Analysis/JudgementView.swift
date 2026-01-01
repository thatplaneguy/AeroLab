//
//  JudgementView.swift
//  AeroLab
//
//  Created by Pranav on 24/12/2025.
//

import SwiftUI

struct JudgementView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 1: Basic Data Analysis",
            totalScreens: 8,
            currentScreenIndex: 6,
            title: "Outliers & Inconsistencies",
            showCard: true,
            onContinue: {
                path.append("DataAnalysisQuiz1")
            },
            onPrevious: {
                path.removeLast()
            },
            
        ) {
            Text("""
                ​In the real world, data does not always follow a consistent pattern. Sensors may drift, environments may change, and unexpected events may occur. Hence, datasets may often contain outliers.
                
                Outliers are values which do not follow the general pattern of the rest of the data. Within aviation, outliers could indicate unusual operating conditions or perhaps a physical failure within the system. Engineers must find the cause of this outlier using the rest of the available data.
                
                A common error is to simply ignore these values and remove them from the dataset. Within engineering (and every industry), however, ignoring these values without understanding the true cause of them could hide lethal behaviour. For example, an aircraft that experiences expected behaviour 99% of the time, but fails uncontrollably 1% of the time is not a safe aircraft to fly on. Irrespective of whether the average performance is acceptable, if the extremes are unacceptable then neither is the aircraft's performance.
                
                The correct way to handle outliers is to understand and investigate their origin. For example, testing whether this behaviour is reproducible under certain conditions, whether it aligns with the theoretical behaviour, or whether there are physical limitations. Through models, simulations, and design assumptions, a holistic view can be used to accurately cater for these outliers.
                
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
        JudgementView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
