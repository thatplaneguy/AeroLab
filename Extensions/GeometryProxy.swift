//
//  GeometryProxy.swift
//  AeroLab
//
//  Created by Pranav on 28/09/2025.
//

import SwiftUI

extension GeometryProxy
{
    var screenWidth: CGFloat { size.width }
    var screenHeight: CGFloat { size.height }
    var isLargeScreen: Bool { screenWidth > 800 }
    
    var width: CGFloat { min(screenWidth, 1000) }
    var height: CGFloat { min(screenHeight, 1300) }
    
    var titleSize: CGFloat { isLargeScreen ? width * 0.08 : width * 0.12 }
    var imageSize: CGFloat { isLargeScreen ? width * 0.25 : width * 0.5 }
    var textSize: CGFloat { isLargeScreen ? width * 0.035 : width * 0.045 }
    var buttonPadding: CGFloat { isLargeScreen ? 18 : 14 }
    var buttonWidth: CGFloat { isLargeScreen ? width * 0.5 : width * 0.7 }
    var horizontalPadding: CGFloat { isLargeScreen ? 30 : 15 }
    var buttonHeight: CGFloat { height * 0.09 }
}

