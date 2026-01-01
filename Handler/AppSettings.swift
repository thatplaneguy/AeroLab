//
//  AppSettings.swift
//  AeroLab
//
//  Created by Pranav on 25/10/2025.
//


import SwiftUI

class AppSettings: ObservableObject {
    @AppStorage("isDarkMode") var isDarkMode: Bool = false {
        didSet { objectWillChange.send() }
    }
}
