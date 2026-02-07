//
//  ThemeManager.swift
//  AeroLab
//
//  Created by Pranav on 16/11/2025.
//

import SwiftUI

struct ThemeManager {
    static let themes: [String: ThemePalette] = [
        "default": ThemePalette(
            backgroundLight: Color(red: 245/255, green: 240/255, blue: 230/255),
            backgroundDark:  Color(red: 38/255, green: 36/255, blue: 33/255),

            surfaceLight: Color(red: 224/255, green: 206/255, blue: 177/255),
            surfaceDark:  Color(red: 65/255, green: 57/255, blue: 45/255),

            accentLight: Color(red: 140/255, green: 111/255, blue: 78/255),
            accentDark:  Color(red: 105/255, green: 83/255, blue: 58/255),

            textLight: Color(red: 31/255, green: 26/255, blue: 20/255),
            textDark:  Color(red: 240/255, green: 228/255, blue: 213/255),

            cardLight: Color(red: 227/255, green: 216/255, blue: 195/255),
            cardDark:  Color(red: 58/255, green: 52/255, blue: 45/255)
        ),


        // MARK: - Sequoia
        "rose": ThemePalette(
            // Backgrounds
            backgroundLight: Color(red: 248/255, green: 245/255, blue: 248/255),   // cool pink-white
            backgroundDark:  Color(red: 18/255,  green: 16/255,  blue: 20/255),    // near-black with pink bias

            // Surfaces (navigation / structure)
            surfaceLight: Color(red: 236/255, green: 224/255, blue: 234/255),      // pale structural pink
            surfaceDark:  Color(red: 46/255,  green: 32/255,  blue: 44/255),       // deep plum-pink

            // Accents (signal only)
            accentLight: Color(red: 232/255, green: 128/255, blue: 180/255),       // strong light pink
            accentDark:  Color(red: 248/255, green: 170/255, blue: 212/255),       // lifted, clean pink

            // Text
            textLight: Color(red: 24/255,  green: 22/255,  blue: 26/255),          // ink with warmth
            textDark:  Color(red: 236/255, green: 232/255, blue: 238/255),         // soft white

            // Cards
            cardLight: Color(red: 236/255, green: 224/255, blue: 235/255),         // washed pink (not grey)
            cardDark:  Color(red: 34/255,  green: 24/255,  blue: 36/255)           // raised dark plum
        ),

        // MARK: - Midnight
        "midnight": ThemePalette(
            backgroundLight: Color(red: 232/255, green: 232/255, blue: 248/255),
            backgroundDark:  Color(red: 35/255,  green: 35/255, blue: 41/255),

            surfaceLight: Color(red: 205/255, green: 205/255, blue: 240/255),
            surfaceDark:  Color(red: 51/255, green: 51/255, blue: 82/255),

            accentLight: Color(red: 72/255, green: 47/255, blue: 135/255),
            accentDark: Color(red: 120/255, green: 80/255, blue: 200/255),

            textLight: Color(red: 32/255, green: 30/255, blue: 38/255),
            textDark:  Color(red: 227/255, green: 217/255, blue: 250/255),

            cardLight: Color(red: 215/255, green: 215/255, blue: 243/255),
            cardDark:  Color(red: 43/255, green: 43/255, blue: 59/255)
        ),

        // MARK: - Icy
        "icy": ThemePalette(
            backgroundLight: Color(red: 245/255, green: 250/255, blue: 254/255),
            backgroundDark:  Color(red: 18/255, green: 24/255, blue: 26/255),

            surfaceLight: Color(red: 200/255, green: 220/255, blue: 225/255),
            surfaceDark:  Color(red: 40/255, green: 70/255, blue: 80/255),

            accentLight: Color(red: 14/255, green: 149/255, blue: 171/255),
            accentDark:  Color(red: 20/255, green: 110/255, blue: 130/255),

            textLight: Color(red: 1/255, green: 20/255, blue: 23/255),
            textDark:  Color(red: 213/255, green: 234/255, blue: 237/255),

            cardLight: Color(red: 215/255, green: 235/255, blue: 240/255),
            cardDark:  Color(red: 47/255, green: 60/255, blue: 77/255)
        ),


        // MARK: - Sunset
        "sunset": ThemePalette(
            backgroundLight: Color(red: 255/255, green: 247/255, blue: 242/255),
            backgroundDark:  Color(red: 51/255, green: 44/255, blue: 40/255),

            surfaceLight: Color(red: 224/255, green: 217/255, blue: 197/255),
            surfaceDark:  Color(red: 82/255, green: 65/255, blue: 55/255),

            accentLight: Color(red: 163/255, green: 103/255, blue: 57/255),
            accentDark:  Color(red: 117/255, green: 74/255, blue: 41/255),

            textLight: Color(red: 35/255, green: 25/255, blue: 20/255),
            textDark:  Color(red: 245/255, green: 230/255, blue: 220/255),
            
            cardLight: Color(red: 255/255, green: 228/255, blue: 210/255),
            cardDark:  Color(red: 70/255, green: 55/255, blue: 45/255)
        ),


        // MARK: - Forest
        "forest": ThemePalette(
            backgroundLight: Color(red: 248/255, green: 250/255, blue: 238/255),
            backgroundDark:  Color(red: 36/255, green: 38/255, blue: 29/255),

            surfaceLight: Color(red: 196/255, green: 204/255, blue: 170/255),
            surfaceDark:  Color(red: 58/255, green: 64/255, blue: 39/255),

            accentLight: Color(red: 116/255, green: 130/255, blue: 70/255),
            accentDark:  Color(red: 89/255, green: 99/255, blue: 54/255),

            textLight: Color(red: 29/255, green: 31/255, blue: 25/255),
            textDark: Color(red: 244/255, green: 250/255, blue: 225/255),

            cardLight: Color(red: 223/255, green: 229/255, blue: 203/255),
            cardDark:  Color(red: 58/255, green: 61/255, blue: 48/255)
        )
    ]
}
