//
//  LoginView.swift
//  AIJournalApp
//
//  Created by Sahil Nale on 12/1/25.
//

import SwiftUI

struct LoginView: View {
    @Environment(\.dismiss) var dismiss
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isPasswordVisible: Bool = false
    @State private var showSignUp: Bool = false
    @FocusState private var focusedField: Field?
    
    enum Field {
        case email, password
    }
    
    var body: some View {
        ZStack {
            AppTheme.blueGradient
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(12)
                    }
                    Spacer()
                }
                .padding(.horizontal, AppTheme.spacingXLarge)
                .padding(.top, AppTheme.spacingLarge)
                
                Spacer()
                
                // Form
                VStack(spacing: AppTheme.spacingXLarge) {
                    // Title
                    VStack(spacing: AppTheme.spacingSmall) {
                        Text("Welcome Back")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                        
                        Text("Sign in to continue your cognitive health journey")
                            .font(.system(size: 17, weight: .regular, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.bottom, AppTheme.spacingLarge)
                    
                    // Email
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email")
                            .font(.system(size: 15, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                        
                        TextField("", text: $email, prompt: Text("Enter your email").foregroundColor(AppTheme.textTertiary))
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .textContentType(.emailAddress)
                            .focused($focusedField, equals: .email)
                            .font(.system(size: 17, weight: .regular, design: .rounded))
                            .foregroundColor(AppTheme.blueDark)
                            .padding(AppTheme.spacingMedium)
                            .background(Color.white)
                            .cornerRadius(AppTheme.cornerRadiusSmall)
                            .overlay(
                                RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall)
                                    .stroke(focusedField == .email ? AppTheme.accentCyan : Color.clear, lineWidth: 2)
                            )
                    }
                    
                    // Password
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Password")
                            .font(.system(size: 15, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                        
                        HStack {
                            Group {
                                if isPasswordVisible {
                                    TextField("", text: $password, prompt: Text("Enter your password").foregroundColor(AppTheme.textTertiary))
                                        .textContentType(.password)
                                } else {
                                    SecureField("", text: $password, prompt: Text("Enter your password").foregroundColor(AppTheme.textTertiary))
                                        .textContentType(.password)
                                }
                            }
                            .focused($focusedField, equals: .password)
                            .font(.system(size: 17, weight: .regular, design: .rounded))
                            .foregroundColor(AppTheme.blueDark)
                            
                            Button(action: {
                                isPasswordVisible.toggle()
                            }) {
                                Image(systemName: isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                                    .foregroundColor(AppTheme.blueMid)
                                    .font(.system(size: 18))
                            }
                        }
                        .padding(AppTheme.spacingMedium)
                        .background(Color.white)
                        .cornerRadius(AppTheme.cornerRadiusSmall)
                        .overlay(
                            RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall)
                                .stroke(focusedField == .password ? AppTheme.accentCyan : Color.clear, lineWidth: 2)
                        )
                    }
                    
                    // Forgot Password
                    HStack {
                        Spacer()
                        Button(action: {}) {
                            Text("Forgot Password?")
                                .font(.system(size: 15, weight: .medium, design: .rounded))
                                .foregroundColor(.white)
                        }
                    }
                    
                    // Sign In Button
                    Button(action: {}) {
                        Text("Sign In")
                            .font(.system(size: 18, weight: .semibold, design: .rounded))
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(email.isEmpty || password.isEmpty)
                    .opacity(email.isEmpty || password.isEmpty ? 0.6 : 1.0)
                    .padding(.top, AppTheme.spacingSmall)
                    
                    // Info text
                    HStack(spacing: 6) {
                        Image(systemName: "info.circle.fill")
                            .font(.system(size: 14))
                            .foregroundColor(AppTheme.textTertiary)
                        Text("Your data is encrypted and HIPAA-compliant")
                            .font(.system(size: 13, weight: .regular, design: .rounded))
                            .foregroundColor(AppTheme.textTertiary)
                    }
                    .padding(.top, AppTheme.spacingSmall)
                    
                    // Sign Up Link
                    HStack(spacing: 4) {
                        Text("Don't have an account?")
                            .font(.system(size: 15, weight: .regular, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)
                        
                        Button(action: {
                            showSignUp = true
                        }) {
                            Text("Sign Up")
                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.top, AppTheme.spacingMedium)
                }
                .padding(.horizontal, AppTheme.spacingXLarge)
                .frame(maxWidth: 400)
                
                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationDestination(isPresented: $showSignUp) {
            SignUpView()
        }
    }
}

#Preview {
    NavigationStack {
        LoginView()
    }
}
