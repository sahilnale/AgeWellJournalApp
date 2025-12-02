//
//  LandingView.swift
//  AIJournalApp
//
//  Created by Sahil Nale on 12/1/25.
//

import SwiftUI

struct LandingView: View {
    @State private var showLogin = false
    @State private var showSignUp = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.blueGradient
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    Spacer()
                    
                    // Hero Section
                    VStack(spacing: AppTheme.spacingLarge) {
                        Image(systemName: "brain.head.profile")
                            .font(.system(size: 72, weight: .medium))
                            .foregroundColor(.white)
                            .shadow(color: Color.black.opacity(0.2), radius: 12, x: 0, y: 6)
                        
                        VStack(spacing: AppTheme.spacingSmall) {
                            Text("Cognito Journal")
                                .font(.system(size: 38, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                            
                            Text("Track cognitive health through intelligent journaling")
                                .font(.system(size: 17, weight: .regular, design: .rounded))
                                .foregroundColor(AppTheme.textSecondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, AppTheme.spacingXLarge)
                            
                            // Value proposition
                            Text("Early detection of cognitive changes through AI-powered language analysis")
                                .font(.system(size: 15, weight: .regular, design: .rounded))
                                .foregroundColor(AppTheme.textTertiary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, AppTheme.spacingXLarge)
                                .padding(.top, AppTheme.spacingSmall)
                        }
                    }
                    
                    Spacer()
                    
                    // Features with descriptions
                    VStack(spacing: AppTheme.spacingLarge) {
                        HStack(spacing: AppTheme.spacingMedium) {
                            FeatureCard(
                                icon: "text.book.closed.fill",
                                title: "Simple Journaling",
                                description: "Easy-to-use interface"
                            )
                            FeatureCard(
                                icon: "mic.circle.fill",
                                title: "Voice Entries",
                                description: "Speak naturally"
                            )
                        }
                        
                        HStack(spacing: AppTheme.spacingMedium) {
                            FeatureCard(
                                icon: "chart.line.uptrend.xyaxis",
                                title: "Health Insights",
                                description: "AI-powered analysis"
                            )
                            FeatureCard(
                                icon: "lock.shield.fill",
                                title: "Secure & Private",
                                description: "HIPAA-compliant"
                            )
                        }
                    }
                    .padding(.horizontal, AppTheme.spacingXLarge)
                    
                    Spacer()
                    
                    // CTA Buttons
                    VStack(spacing: AppTheme.spacingMedium) {
                        Button(action: {
                            showSignUp = true
                        }) {
                            Text("Get Started")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                        }
                        .buttonStyle(PrimaryButtonStyle())
                        
                        Button(action: {
                            showLogin = true
                        }) {
                            Text("Sign In")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                        }
                        .buttonStyle(SecondaryButtonStyle())
                    }
                    .padding(.horizontal, AppTheme.spacingXLarge)
                    .padding(.bottom, AppTheme.spacingXXLarge)
                }
            }
            .navigationDestination(isPresented: $showLogin) {
                LoginView()
            }
            .navigationDestination(isPresented: $showSignUp) {
                SignUpView()
            }
        }
    }
}

struct FeatureCard: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.15))
                    .frame(width: 56, height: 56)
                
                Image(systemName: icon)
                    .font(.system(size: 24, weight: .medium))
                    .foregroundColor(.white)
            }
            
            VStack(spacing: 4) {
                Text(title)
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                
                Text(description)
                    .font(.system(size: 12, weight: .regular, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, AppTheme.spacingMedium)
    }
}

#Preview {
    LandingView()
}
