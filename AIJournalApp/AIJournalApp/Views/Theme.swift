//
//  Theme.swift
//  AIJournalApp
//
//  Created by Sahil Nale on 12/1/25.
//

import SwiftUI

struct AppTheme {
    // Blue Gradient Colors
    static let blueDark = Color(red: 0.12, green: 0.25, blue: 0.58)
    static let blueMid = Color(red: 0.18, green: 0.4, blue: 0.75)
    static let blueLight = Color(red: 0.3, green: 0.55, blue: 0.85)
    static let blueBright = Color(red: 0.4, green: 0.65, blue: 0.92)
    
    // Accent Colors
    static let accentCyan = Color(red: 0.25, green: 0.8, blue: 0.95)
    static let accentTeal = Color(red: 0.15, green: 0.7, blue: 0.8)
    
    // Text Colors
    static let textWhite = Color.white
    static let textLight = Color.white.opacity(0.95)
    static let textSecondary = Color.white.opacity(0.75)
    static let textTertiary = Color.white.opacity(0.55)
    
    // Typography - More refined
    static let displayFont: Font = .system(size: 42, weight: .bold, design: .rounded)
    static let largeTitleFont: Font = .system(size: 34, weight: .bold, design: .rounded)
    static let titleFont: Font = .system(size: 26, weight: .semibold, design: .rounded)
    static let headlineFont: Font = .system(size: 20, weight: .semibold, design: .rounded)
    static let bodyFont: Font = .system(size: 16, weight: .regular, design: .rounded)
    static let bodyFontLarge: Font = .system(size: 18, weight: .medium, design: .rounded)
    static let captionFont: Font = .system(size: 14, weight: .regular, design: .rounded)
    static let smallFont: Font = .system(size: 13, weight: .regular, design: .rounded)
    
    // Spacing - More refined
    static let spacingXS: CGFloat = 4
    static let spacingSmall: CGFloat = 8
    static let spacingMedium: CGFloat = 16
    static let spacingLarge: CGFloat = 28
    static let spacingXLarge: CGFloat = 40
    static let spacingXXLarge: CGFloat = 56
    static let spacingXXXLarge: CGFloat = 72
    
    // Corner Radius
    static let cornerRadius: CGFloat = 28
    static let cornerRadiusMedium: CGFloat = 20
    static let cornerRadiusSmall: CGFloat = 18
    
    // Shadows
    static let shadowSmall = Color.black.opacity(0.15)
    static let shadowMedium = Color.black.opacity(0.25)
    static let shadowLarge = Color.black.opacity(0.35)
    
    // Blue Gradient Background
    static var blueGradient: LinearGradient {
        LinearGradient(
            colors: [blueDark, blueMid, blueLight, blueBright],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

// Premium Primary Button
struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 18, weight: .semibold, design: .rounded))
            .foregroundColor(AppTheme.blueDark)
            .frame(maxWidth: .infinity)
            .frame(height: 58)
            .background(
                LinearGradient(
                    colors: [Color.white, Color.white.opacity(0.98)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(AppTheme.cornerRadius)
            .shadow(color: Color.black.opacity(0.2), radius: 16, x: 0, y: 8)
            .shadow(color: Color.white.opacity(0.1), radius: 1, x: 0, y: -1)
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: configuration.isPressed)
    }
}

// Premium Secondary Button
struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 18, weight: .semibold, design: .rounded))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 58)
            .background(
                ZStack {
                    RoundedRectangle(cornerRadius: AppTheme.cornerRadius)
                        .fill(Color.white.opacity(0.12))
                    
                    RoundedRectangle(cornerRadius: AppTheme.cornerRadius)
                        .stroke(
                            LinearGradient(
                                colors: [Color.white.opacity(0.6), Color.white.opacity(0.3)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                }
            )
            .shadow(color: Color.black.opacity(0.15), radius: 12, x: 0, y: 6)
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: configuration.isPressed)
    }
}

// Premium Glass Card
struct GlassCardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                ZStack {
                    // Base blur
                    RoundedRectangle(cornerRadius: AppTheme.cornerRadius)
                        .fill(.ultraThinMaterial)
                    
                    // Overlay for depth
                    RoundedRectangle(cornerRadius: AppTheme.cornerRadius)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.18),
                                    Color.white.opacity(0.12)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    
                    // Border
                    RoundedRectangle(cornerRadius: AppTheme.cornerRadius)
                        .stroke(
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.5),
                                    Color.white.opacity(0.2),
                                    Color.white.opacity(0.1)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                }
            )
            .shadow(color: Color.black.opacity(0.2), radius: 24, x: 0, y: 12)
            .shadow(color: Color.white.opacity(0.1), radius: 1, x: 0, y: -1)
    }
}

extension View {
    func glassCard() -> some View {
        modifier(GlassCardModifier())
    }
}
