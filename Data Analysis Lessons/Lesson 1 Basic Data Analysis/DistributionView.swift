//
//  DistributionView.swift
//  AeroLab
//
//  Created by Pranav on 24/12/2025.
//

import SwiftUI

struct DistributionView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        GeometryReader { geo in
            LessonContainer(
                path: $path,
                projectTitle: "Lesson 1: Basic Data Analysis",
                totalScreens: 8,
                currentScreenIndex: 5,
                title: "Distribution",
                showCard: true,
                onContinue: {
                    path.append("JudgementView")
                },
                onPrevious: {
                    path.removeLast()
                },
                
            ) {
                Text("""
                    The next step after collecting basic measures such as the mean and standard deviation, the next step is to find out how the data is distributed. A distribution describes how frequently different values occur, and in the field of engineering, allow us to model uncertainty, predict behaviour, and inform us to make safer design decisions.
                    
                    The first, most important type of distribution is the normal / Gaussian Distribution. Many continuous forms of measurement in flight, such as airspeed fluctuations, sensor noise, or turbulence-induced accleration tend to group around a mean value with a symmetric spread. This happens due to the Central Limit Theorem, which states that the sum of many small independent events will tend towards a normal distribution, even if the individual events themselves are not normally distributed normally.
                    
                    The Central Limit Theorem tells us that as we take larger samples, where n is the number of samples, as n → ∞, the distribution of the means of the samples approaches a normal distribution, irrespective of whether the samples were skewed, provided that there is a finite variance. This effect of the CLT allows us to predict average behaviour in a reliable manner, making patterns easier to interpret without ignoring real variations. Techniques such as data smoothing can further reduce noise and make trends more apparent whilst preserving outliers.
                    ​
                    """)
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(Color.colorGunMetal)
                .multilineTextAlignment(.leading)
                .lineSpacing(5)
                .padding(.vertical, 5)
                
                VStack {
                    ZStack {
                        CentralLimitView(graphHeight: geo.size.height * 0.35)
                            .padding(.vertical)
                    }
                    .frame(height: geo.size.height * 0.35)
                }
                .padding(.top, 20)
                .padding(.bottom, 50)
                .padding(.horizontal, -15)
                
                Text("""
                    From these graphs, we can see that the sum of all independent events tend towards a normal distribution.
                    
                    For normally distributed data, the standard deviation is quite useful. Around 68% of the data is within 1σ, 95% is within 2σ, and 99.7% is within 3σ. This allows us to quantify the uncertainty of the data, which is especially useful in control systems, margins for structure, and safety buffers which are designed to accomodate for values that are several standard deviations away from the mean, improving the reliability.
                    
                    As mentioned previously, however, not all data is continuous. Some events also involve sampling discrete events, in which case we would follow the Poisson distribution. The Poisson models the probability of a certain number of events occuring in a fixed interval of time (assuming these events are independent). Within aviation, this could be used to describe the number of bird strikes per year, or the number of instances of turbulance per flight, and Poisson allows us to estimate risk and likelihood. 
                    
                    Furthermore, the Binomial Distribution allows us to model events with a fixed number of trials, a fixed probability of success, and events with only two outcomes (eg success and failure), but is less useful for continuous flight data.
                    
                    Using these distributions we can model and predict scenarios, allowing engineers to design both efficiently and safely for the future.
                    
                    Distributions, however, are not always symmetric. Skewed data occurs when values are weighted to one side, pulling the mean with it. A left skew has a long tail to the right (meaning the high-value data is on the right), whilst a right skew has a long tail to the left (meaning the high-value data is on the left). Skews can affect averages and hence predictions.
                    
                    Finite variance means that the spread of data is limited - i.e. extreme values exist but they do not grow infinitely, so the values of a random variable do not deviate infinitely far from the mean, which is a key assumption made in many statistical models. 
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
}

#Preview {
    NavigationStack {
        DistributionView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
