//
//  DataAnalysisCredits1.swift
//  AeroLab
//
//  Created by Pranav on 24/12/2025.
//

import SwiftUI

struct DataAnalysisCredits1: View {
    
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    
    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Control Systems",
            totalScreens: 8,
            currentScreenIndex: 8,
            title: "Quiz Explanation",
            showCard: true,
            onContinue: { path = NavigationPath() },
            onPrevious: { path.removeLast() }
        ) {
            
            if progressManager.hasCompletedQuiz(for: "Lesson 1 Basic Data Analysis")
            {
                Group {
                    Text("This section explains each quiz question in detail, why the correct answer is correct, and why the others are wrong.")
                        .bold()
                    
                    Text("\nQuestion 1 - An aircraft’s true vertical acceleration varies continuously with time, but the IMU records values every 0.02 s. Which statement is most accurate?")
                        .bold()
                    
                    Text("Answer: The data is discrete and only approximates the true motion. The IMU takes snapshots of a continuous process, so the recorded values are sampled, not truly continuous. \n\nWhy the others are wrong: The motion is continuous in reality, but this does not make the recorded data continuous. A higher sampling rate improves approximation but never makes it truly continuous.")
                    
                    Text("\nQuestion 2 - Two datasets describe wing bending stress:\n- Dataset A: Mean = 120 MPa, σ = 5 MPa\n- Dataset B: Mean = 115 MPa, σ = 25 MPa\n\nMaterial failure occurs at 160 MPa. Which conclusion is most correct?")
                        .bold()
                    
                    Text("Answer: Dataset B presents higher failure risk. Even though the mean is lower, the higher variance means that some readings are more likely to reach or exceed the limit of failure. \n\nWhy the others are wrong: Dataset A isn’t automatically unsafe - it has a lower variance which makes it safer than B. Thinking that a lower mean automatically means that it is safer is incorrect. The datasets are not equally safe because variance strongly affects extremes.")
                    
                    Text("\nQuestion 3 - Which scenario is least likely to represent random noise?")
                        .bold()
                    
                    Text("Answer: Correlation with airspeed. Random noise should be independent of other variables, so a correlation highlights systematic effects, not noise. \n\nWhy the others are wrong: White spectral content, zero mean over time, irreproducibility across runs, and symmetry about the mean are all typical characteristics of random noise.")
                    
                    Text("\nQuestion 4 - A dataset has a skewed distribution with a mean µ and a finite variance. Random samples with size n are taken, and the sample mean, x̄, is calculated. Which statement is most accurate as n → ∞?")
                        .bold()
                    
                    Text("Answer: The distribution of x̄ tends to normal and is centered at µ. This is the Central Limit Theorem: no matter how skewed the original data, averaging enough samples produces a normal distribution. \n\nWhy the others are wrong: The mean does not remain skewed, the distribution does not become uniform, CLT doesn’t require the original data to be normal, and it centers on the mean, not the median.")
                    
                    Text("\nQuestion 5 - A single data point indicates transient loss of lift during a test. It cannot be reproduced. What is the best course of action?")
                        .bold()
                    
                    Text("Answer: Flag and investigate potential physical mechanisms. As mentioned before, we cannot simply ingore outliers. \n\nWhy the others are wrong: Increasing sample size or ignoring it assumes the issue isn’t real, treating it as sensor error, or removing it may ignore a critical error.")
                    
                    Text("\nQuestion 6 - A dataset from a sensor has a stable mean but increasing variance as airspeed increases. What does this most strongly suggest?")
                        .bold()
                    
                    Text("Answer: A scaling physical instability. The increase in variance with speed likely reflects real physical behavior that scales with the independent variable. \n\nWhy the others are wrong: Sensor noise might not scale predictably with speed, assuming an improper test or central tendency breakdown ignores the pattern, and quantisation error is not related to this scenario.")
                    
                    Text("\nQuestion 7 - A discrete uniform distribution is repeatedly averaged in groups of 40. Which outcome is expected?")
                        .bold()
                    
                    Text("Answer: The distribution approaches normality. The Central Limit Theorem predicts that the means of repeated independent samples converge to a normal distribution. \n\nWhy the others are wrong: It does not remain uniform, it does not become triangular, variance decreases rather than increases, and extremes do not become more frequent.")
                    
                    Text("\nQuestion 8 - Why can aggressive smoothing be dangerous in flight data analysis?")
                        .bold()
                    
                    Text("Answer: It removes high-frequency instabilities. Over-smoothing can hide real variations or critical events, hiding critical errors. \n\nWhy the others are wrong: Smoothing doesn’t inherently increase variance, exaggerate noise, or introduce bias if done carefully. The main danger is hiding real signal.")
                    
                    Text("\nQuestion 9 - How should engineers interpret data?")
                        .bold()
                    
                    Text("Answer: Extremes define safety. In engineering, even a single extreme event can compromise safety and so they are more critical than averages. \n\nWhy the others are wrong: Averages alone can be misleading, large datasets don’t remove risk, outliers are not always errors, and idealised normal distributions rarely emphasise real-world extremes.")
                    
                    Text("\nCredits: Lesson content made using my own knowledge")
                        .bold()
                }
                .foregroundColor(Color.colorGunMetal)
                .multilineTextAlignment(.leading)
                .lineSpacing(5)
            }
            else
            {
                Text("Please complete the quiz first.")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(Color.colorGunMetal)
                    .multilineTextAlignment(.leading)
                    .lineSpacing(5)
                    .padding(.horizontal, 20)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            
        }
    }
}

#Preview {
    NavigationStack {
        DataAnalysisCredits1(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
