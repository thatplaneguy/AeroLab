//
//  DataSpreadView.swift
//  AeroLab
//
//  Created by Pranav on 24/12/2025.
//

import SwiftUI

struct DataSpreadView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 1: Basic Data Analysis",
            totalScreens: 8,
            currentScreenIndex: 4,
            title: "Spread & Central Tendency",
            showCard: true,
            onContinue: {
                path.append("DistributionView")
            },
            onPrevious: {
                path.removeLast()
            },
            
        ) {
            Text("""
                Once data has been collected, what happens next?
                
                There are multiple ways of analysing a set of data. One such way is looking at the central tendency of the data - the mean, median, and mode.
                
                The mean is the average of all the data. In aeronautics, this could be the average roll rate, or average glide time of an aircraft. One big issue with the mean is that it can become heavily affected by skewed data. Imagine a set of marks collected from students. If nearly all students scored between 90 and 100, we could say that it is a reasonable assumption to think that the mean would be in that range as well. Now, in that set of data, what if one student got 0? This would heavily pull the mean down and unfairly represent the data, as this student may be an anomaly (for example, they may have cheated and got 0), and so the mean assumes that there is a symmetric spread of data which is rarely the case.
                
                The median is the central value when the data is ordered, and is affected much less by extreme cases. For example, ordering the set of marks by ascending value, the median would be somewhere in the 90s, and so this would better represent the class's average.
                
                The mode is the most frequently occuring value. In terms of aeronautics, this can show the aircraft's preferred operating conditions or stable values, such as a common descent rate during a controlled glide. 
                
                Another way of analysing a set of data is to look at its spread.
                
                This includes range (the difference between the highest and lowest value), variance, and standard deviation.
                
                Variance measures how much the data deviates from the mean.
                Variance can be calculated through the forumla:
                
                σ² = (∑x² / n) - x̄²
                
                Where σ² is variance, ∑x² is the sum of the squared data, and x̄ is the mean. 
                
                Standard Deviation shows the sensitivity of the data, and is the most commonly used measure of spread. 
                
                σ = √σ²
                
                Where σ = standard deviation, and σ² is variance.
                
                Two aircraft can have the same mean performance but differing spreads. In engineering, reliability and predictability is preferred rather than hoping that it is optimal on average, which is why spread is a more valuable description of data rather than its peak performance.
                ​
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
        DataSpreadView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
