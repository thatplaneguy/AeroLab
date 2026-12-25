# AeroLab

### A tool for experimenting and inspiring the future generations of engineers

**AeroLab is an interactive aerospace education platform designed to make aerospace engineering accessible to students aged 11–18 through practical experiments, interactive lessons and computational exploration.**

Built with SwiftUI, AeroLab combines aerospace theory with hands-on learning, allowing students to explore the principles behind flight, materials and engineering systems.

<p align="center">
  <img src="https://img.shields.io/badge/Platform-iOS%20%7C%20iPadOS-007AFF?style=flat-square" />
  <img src="https://img.shields.io/badge/Language-Swift%206-F05138?style=flat-square&logo=swift&logoColor=white" />
  <img src="https://img.shields.io/badge/Framework-SwiftUI-0071E3?style=flat-square" />
  <img src="https://img.shields.io/badge/Minimum%20iOS-16.0%2B-555555?style=flat-square" />
  <img src="https://img.shields.io/badge/Category-Education-16A085?style=flat-square" />
</p>

---

## Overview

Aerospace engineering brings together physics, mathematics, materials science and computational thinking. However, much of its underlying theory can be difficult to visualise through traditional classroom teaching.

AeroLab aims to bridge this gap.

Through structured learning modules, interactive experiments and augmented reality (AR), students can investigate engineering principles and develop an understanding of how they apply to real-world aerospace systems.

The platform is designed around four core learning areas:

| Module | Focus |
|:---|:---|
| **Aerodynamics** | Lift, drag, airflow and the principles governing flight |
| **Data Analysis** | Interpreting experimental data and understanding engineering relationships |
| **Materials Science** | Mechanical properties, stress, strain and material behaviour |
| **Experimentation** | Applying theoretical concepts through practical engineering activities |

## Features

### Augmented Reality

The app features augmented reality by displaying results of experiments onto your physical space, making it easier to visualise trends as well as updating data in real time.

### Aerodynamics

Explore the physics of flight through interactive lessons covering fundamental aerodynamic principles.

- Understand lift and drag.
- Investigate airflow and aerodynamic behaviour.
- Explore the relationship between aircraft geometry and performance.

### Engineering & Data Analysis

Develop an understanding of how engineers interpret experimental results.

- Explore relationships between physical quantities.
- Analyse engineering data.
- Connect mathematical models with real-world observations.

### Materials Science

Investigate the mechanical properties of materials and their importance in aerospace structures.

- Explore stress and strain.
- Understand Young's modulus.
- Investigate material behaviour under loading.

### Interactive Experiments & AR

Move beyond theoretical explanations through practical activities.

- Paper-plane experiments exploring aerodynamic principles.
- Augmented reality graphing.
- Visual exploration of engineering concepts.

### Machine Learning

AeroLab incorporates a Core ML-based lesson recommendation system to help guide students towards relevant learning content.

The recommendation model considers learning-related inputs, including subject interests, performance and difficulty preferences, to generate lesson recommendations.
Whilst the model has been initially generated on synthetic data, it improves as the user base grows.

---

## Technology Stack

| Technology | Application |
|:---|:---|
| **Swift 6** | Core application development |
| **SwiftUI** | User interface and application architecture |
| **Core ML** | Lesson recommendation system |
| **ARKit** | Augmented reality functionality |
| **Create ML** | Machine learning model development |
| **Apple Frameworks** | Native iOS and iPadOS functionality |

## Project Structure

```text
AeroLab/
│
├── Aerodynamics Lessons/
│
├── Data Analysis Lessons/
│
├── Materials Lessons/
│
├── Experiment Lessons/
│
├── Assets.xcassets/
│
├── Extensions/
│
├── Handler/
│
├── MLModels/
│   └── CompiledModel.mlmodelc
│
├── Models/
│
├── Resources/
│
├── Views/
│
├── ContentView.swift
├── LaunchView.swift
├── LessonRecommendationModel.swift
├── MyApp.swift
│
└── Package.swift
```

## Getting Started

### Requirements

- An Apple device running iOS 16 or later.
- Xcode or a compatible version of Swift Playgrounds.
- Swift 6 toolchain.

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/thatplaneguy/AeroLab.git
   ```

2. Navigate to the project directory:

   ```bash
   cd AeroLab
   ```

3. Open `Package.swift` in Xcode or a compatible Swift Playgrounds environment.

4. Select an iOS simulator or connected device.

5. Build and run the application.

**Note:** AR functionality requires a compatible device with camera access.

---

## Project Goals

AeroLab was developed around three main objectives:

1. **Accessibility:** Make aerospace engineering concepts approachable for students without requiring an advanced mathematical or scientific background.

2. **Practical learning:** Encourage experimentation and independent exploration rather than relying exclusively on theoretical explanations.

3. **Personalisation:** Explore how machine learning can help tailor educational content to individual learning interests and preferences.

## Future Development

Potential areas for further development include:

- Additional aerospace engineering modules.
- More interactive aerodynamic simulations.
- Expanded AR-based experiments.
- Improved lesson recommendation and personalisation.
- Additional engineering data visualisation tools.
- More opportunities for students to design and evaluate their own experiments.

## Contributing

Suggestions, bug reports and ideas for improving AeroLab are welcome.

## Author

**Pranav** — [@thatplaneguy](https://github.com/thatplaneguy)

Developed as an exploration of engineering and education.
