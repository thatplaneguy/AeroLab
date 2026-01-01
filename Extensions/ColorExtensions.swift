//
//  ColorExtensions.swift
//  AeroLab
//
//  Created by Pranav on 28/09/2025.
//

import SwiftUI

extension Color
{
    
    static let background = Color(
        light: Color(red: 248/255, green: 246/255, blue: 240/255),
        dark:  Color(red: 40/255, green: 36/255, blue: 39/255)
    )

    static let backgroundInverse = Color(
        light:  Color(red: 40/255, green: 36/255, blue: 39/255),
        dark:   Color(red: 245/255, green: 242/255, blue: 235/255)
    )

    static let container = Color(
        light:  Color(red: 210/255, green: 210/255, blue: 210/255),
        dark:   Color(red: 60/255,  green: 60/255,  blue: 60/255)
    )
    
    static let accentColor = Color(red: 62 / 255, green: 146 / 255, blue: 204 / 255)
    
    static let colorBeige = Color(
        light: Color(red: 217 / 255, green: 202 / 255, blue: 179 / 255),
        dark: Color(red: 217 / 255, green: 202 / 255, blue: 179 / 255)
    )
    
    static let cardBackground = Color(
        light: Color("#FFFFFF"),
        dark: Color("1C1C1E")
    )
    
    static let cardBackgroundGray = Color(
        light: Color(red: 255 / 255, green: 255 / 255, blue: 255 / 255),
        dark: Color(red: 51 / 255, green: 53 / 255, blue: 58 / 255)
    )
    
    static let colorGreenLight = Color(
        light: Color(red: 200/255, green: 230/255, blue: 200/255),
        dark: Color(red: 90/255, green: 115/255, blue: 90/255)
    )
    
    static let colorBlueLight = Color(
        light: Color(red: 180/255, green: 210/255, blue: 250/255),
        dark: Color(red: 75/255, green: 110/255, blue: 150/255)
    )
    
    static let colorPeachLight = Color(
        light: Color(red: 255/255, green: 215/255, blue: 190/255),
        dark: Color(red: 130/255, green: 85/255, blue: 70/255)
    )
    
    static let colorBeigeLight = Color(
        light: Color(red: 240/255, green: 230/255, blue: 210/255),
        dark: Color(red: 110/255, green: 100/255, blue: 85/255)
    )
    
    static let colorRoseLight = Color(
        light: Color(red: 235/255, green: 210/255, blue: 230/255),
        dark: Color(red: 125/255, green: 85/255, blue: 120/255)
    )
    
    static let colorPurple = Color(
        light: Color(red: 0.58, green: 0.44, blue: 0.88),  // #946FE0 — calm violet
        dark:  Color(red: 0.45, green: 0.32, blue: 0.80)   // #734FCC — deeper muted purple
    )
    
    static let colorCrimson = Color(
        light: Color(red: 0.88, green: 0.26, blue: 0.38),  // #E04261 — bold but natural
        dark:  Color(red: 0.70, green: 0.15, blue: 0.28)   // #B22647 — warm, readable red
    )
    
    static let colorGreen = Color(
        light: Color(red: 0.25, green: 0.70, blue: 0.45),  // #40B373 — modern forest green
        dark:  Color(red: 0.18, green: 0.55, blue: 0.35)   // #2E8C59 — subtle darker tone
    )
    
    static let colorCyan = Color(
        light: Color(red: 0.20, green: 0.75, blue: 0.85),  // #33BFD9 — balanced turquoise
        dark:  Color(red: 0.10, green: 0.55, blue: 0.65)   // #1C8CA6 — cooler, deeper cyan
    )
    
    static let colorCyanConstant = Color(
        light: Color(red: 0.20, green: 0.75, blue: 0.85),  // #33BFD9 — balanced turquoise
        dark:  Color(red: 0.20, green: 0.75, blue: 0.85)   // #1C8CA6 — cooler, deeper cyan
    )
    
    static let colorPurpleLight = Color(
        light: Color(red: 220/255, green: 205/255, blue: 245/255),
        dark: Color(red: 100/255, green: 80/255, blue: 135/255)
    )
    
    
    
    static let colorBlue = Color(
        light: Color(red: 204 / 255, green: 232 / 255, blue: 229 / 255),
        dark: Color(red: 204 / 255, green: 232 / 255, blue: 229 / 255)
    )
    
    static let colorDarkBeige = Color(
        light: Color(red: 77 / 255, green: 72 / 255, blue: 63 / 255),
        dark: Color(red: 95 / 255, green: 85 / 255, blue: 66 / 255)
    )
    
    
    static let colorDarkBlue = Color(
        light: Color(red: 5 / 255, green: 31 / 255, blue: 30 / 255),
        dark: Color(red: 5 / 255, green: 31 / 255, blue: 30 / 255)
    )
    
    static let colorSage = Color(
        light: Color(red: 209 / 255, green: 213 / 255, blue: 192 / 255),
        dark: Color(red: 209 / 255, green: 213 / 255, blue: 192 / 255)
    )
    
    static let colorDarkSage = Color(
        light: Color(red: 60 / 255, green: 64 / 255, blue: 49 / 255),
        dark: Color(red: 88 / 255, green: 92 / 255, blue: 76 / 255)
    )
    
    static let colorGunMetalHeadline = Color(
        light: Color(red: 37 / 255, green: 48 / 255, blue: 49 / 255),
        dark: Color(red: 37 / 255, green: 48 / 255, blue: 49 / 255)
    )
    
    static let colorGunMetal = Color(
        light: Color(red: 37 / 255, green: 48 / 255, blue: 49 / 255),
        dark: Color(red: 228 / 255, green: 226 / 255, blue: 225 / 255)
    )
    
    static let colorDarkGreenText = Color(
        light: Color(red: 21 / 255, green: 30 / 255, blue: 11 / 255),
        dark: Color(red: 250 / 255, green: 250 / 255, blue: 250 / 255)
    )
    
    static let colorDarkGreen = Color(
        light: Color(red: 21 / 255, green: 30 / 255, blue: 11 / 255),
        dark: Color(red: 21 / 255, green: 30 / 255, blue: 11 / 255)
    )
    
    static let colorConstantGray = Color(
        light: Color(red: 243 / 255, green: 243 / 255, blue: 250 / 255),
        dark: Color(red: 70 / 255, green: 72 / 255, blue: 77 / 255)
    )
    
    static let colorGray = Color(
        light: Color(red: 243 / 255, green: 243 / 255, blue: 250 / 255),
        dark: Color(red: 51 / 255, green: 53 / 255, blue: 58 / 255)
    )
    
    static let colorDarkGray = Color(
        light: Color(red: 243 / 255, green: 243 / 255, blue: 250 / 255),
        dark: Color(red: 38 / 255, green: 40 / 255, blue: 45 / 255)
    )
    static let colorWhite = Color(
        light: Color(red: 255 / 255, green: 255 / 255, blue: 255 / 255),
        dark: Color(red: 51 / 255, green: 53 / 255, blue: 58 / 255)
    )
    
    static let colorBlack = Color(
        light: Color(red: 9 / 255, green: 9 / 255, blue: 9 / 255),
        dark: Color(red: 255 / 255, green: 255 / 255, blue: 255 / 255)
    )
    
    static let colorDarkYellow = Color(
        light: Color(red: 33 / 255, green: 27 / 255, blue: 4 / 255),
        dark: Color(red: 33 / 255, green: 27 / 255, blue: 4 / 255)
    )
    
    static let colorLightBeige = Color(
        light: Color(red: 245 / 255, green: 240 / 255, blue: 225 / 255),
        dark: Color(red: 245 / 255, green: 240 / 255, blue: 225 / 255)
    )
    
    static let colorIconLightBlue = Color(
        light: Color(red: 155 / 255, green: 209 / 255, blue: 229 / 255),
        dark: Color(red: 155 / 255, green: 209 / 255, blue: 229 / 255)
    )
    
    static let colorLightBlue = Color(
        light: Color(red: 155 / 255, green: 209 / 255, blue: 229 / 255),
        dark: Color(red: 60 / 255, green: 120 / 255, blue: 140 / 255)
    )
    
    static let colorPeach = Color(
        light: Color(red: 255 / 255, green: 185 / 255, blue: 151 / 255),
        dark: Color(red: 255 / 255, green: 185 / 255, blue: 151 / 255)
    )
    
    static let colorRose = Color(
        light: Color(red: 168 / 255, green: 143 / 255, blue: 172 / 255),
        dark: Color(red: 200 / 255, green: 170 / 255, blue: 210 / 255)
    )
    
    static let colorYellow = Color(
        light: Color(red: 238 / 255, green: 226 / 255, blue: 188 / 255),
        dark: Color(red: 238 / 255, green: 226 / 255, blue: 188 / 255)
    )
    
}

extension Color {
    init(light: Color, dark: Color) {
        self = Color(UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light)
        })
    }
}

