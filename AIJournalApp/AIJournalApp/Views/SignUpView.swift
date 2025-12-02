//
//  SignUpView.swift
//  AIJournalApp
//
//  Created by Sahil Nale on 12/1/25.
//

import SwiftUI

struct SignUpView: View {
    @Environment(\.dismiss) var dismiss
    @State private var fullName: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var isPasswordVisible: Bool = false
    @State private var isConfirmPasswordVisible: Bool = false
    @State private var selectedRole: UserRole = .patient
    @State private var showLogin: Bool = false
    @FocusState private var focusedField: Field?
    
    enum Field {
        case fullName, email, password, confirmPassword
    }
    
    enum UserRole: String, CaseIterable {
        case patient = "Patient"
        case clinician = "Clinician"
        case caregiver = "Caregiver"
        
        var icon: String {
            switch self {
            case .patient: return "person.fill"
            case .clinician: return "stethoscope"
            case .caregiver: return "heart.fill"
            }
        }
        
        var description: String {
            switch self {
            case .patient: return "Track your cognitive health"
            case .clinician: return "Monitor patient progress"
            case .caregiver: return "Stay informed about loved ones"
            }
        }
    }
    
    var body: some View {
        ZStack {
            AppTheme.blueGradient
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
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
                    
                    // Form
                    VStack(spacing: AppTheme.spacingXLarge) {
                        // Title
                        VStack(spacing: AppTheme.spacingSmall) {
                            Text("Create Account")
                                .font(.system(size: 32, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                            
                            Text("Join Cognito Journal and start tracking your cognitive health")
                                .font(.system(size: 17, weight: .regular, design: .rounded))
                                .foregroundColor(AppTheme.textSecondary)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.top, AppTheme.spacingXLarge)
                        .padding(.bottom, AppTheme.spacingLarge)
                        
                        // Role Selection
                        VStack(alignment: .leading, spacing: 12) {
                            Text("I am a")
                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                            
                            HStack(spacing: AppTheme.spacingMedium) {
                                ForEach(UserRole.allCases, id: \.self) { role in
                                    Button(action: {
                                        withAnimation(.spring(response: 0.2)) {
                                            selectedRole = role
                                        }
                                    }) {
                                        VStack(spacing: 8) {
                                            Image(systemName: role.icon)
                                                .font(.system(size: 20, weight: .medium))
                                                .foregroundColor(selectedRole == role ? .white : AppTheme.textSecondary)
                                                .frame(width: 44, height: 44)
                                                .background(
                                                    Circle()
                                                        .fill(selectedRole == role ? AppTheme.accentCyan : Color.white.opacity(0.15))
                                                )
                                            
                                            Text(role.rawValue)
                                                .font(.system(size: 13, weight: .medium, design: .rounded))
                                                .foregroundColor(selectedRole == role ? .white : AppTheme.textSecondary)
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, AppTheme.spacingMedium)
                                        .background(
                                            RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall)
                                                .fill(selectedRole == role ? Color.white.opacity(0.2) : Color.white.opacity(0.1))
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall)
                                                        .stroke(selectedRole == role ? Color.white.opacity(0.5) : Color.white.opacity(0.25), lineWidth: selectedRole == role ? 2 : 1)
                                                )
                                        )
                                    }
                                }
                            }
                            
                            // Role description
                            Text(selectedRole.description)
                                .font(.system(size: 13, weight: .regular, design: .rounded))
                                .foregroundColor(AppTheme.textTertiary)
                                .padding(.top, 4)
                        }
                        
                        // Full Name
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Full Name")
                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                            
                            TextField("", text: $fullName, prompt: Text("Enter your full name").foregroundColor(AppTheme.textTertiary))
                                .textContentType(.name)
                                .focused($focusedField, equals: .fullName)
                                .font(.system(size: 17, weight: .regular, design: .rounded))
                                .foregroundColor(AppTheme.blueDark)
                                .padding(AppTheme.spacingMedium)
                                .background(Color.white)
                                .cornerRadius(AppTheme.cornerRadiusSmall)
                                .overlay(
                                    RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall)
                                        .stroke(focusedField == .fullName ? AppTheme.accentCyan : Color.clear, lineWidth: 2)
                                )
                        }
                        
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
                                        TextField("", text: $password, prompt: Text("Create a password").foregroundColor(AppTheme.textTertiary))
                                            .textContentType(.newPassword)
                                    } else {
                                        SecureField("", text: $password, prompt: Text("Create a password").foregroundColor(AppTheme.textTertiary))
                                            .textContentType(.newPassword)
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
                            
                            // Password requirements
                            VStack(alignment: .leading, spacing: 4) {
                                HStack(spacing: 4) {
                                    Image(systemName: password.count >= 8 ? "checkmark.circle.fill" : "circle")
                                        .font(.system(size: 12))
                                        .foregroundColor(password.count >= 8 ? AppTheme.accentCyan : AppTheme.textTertiary)
                                    Text("At least 8 characters")
                                        .font(.system(size: 12, weight: .regular, design: .rounded))
                                        .foregroundColor(AppTheme.textTertiary)
                                }
                            }
                            .padding(.top, 6)
                        }
                        
                        // Confirm Password
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Confirm Password")
                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                            
                            HStack {
                                Group {
                                    if isConfirmPasswordVisible {
                                        TextField("", text: $confirmPassword, prompt: Text("Confirm your password").foregroundColor(AppTheme.textTertiary))
                                            .textContentType(.newPassword)
                                    } else {
                                        SecureField("", text: $confirmPassword, prompt: Text("Confirm your password").foregroundColor(AppTheme.textTertiary))
                                            .textContentType(.newPassword)
                                    }
                                }
                                .focused($focusedField, equals: .confirmPassword)
                                .font(.system(size: 17, weight: .regular, design: .rounded))
                                .foregroundColor(AppTheme.blueDark)
                                
                                Button(action: {
                                    isConfirmPasswordVisible.toggle()
                                }) {
                                    Image(systemName: isConfirmPasswordVisible ? "eye.slash.fill" : "eye.fill")
                                        .foregroundColor(AppTheme.blueMid)
                                        .font(.system(size: 18))
                                }
                            }
                            .padding(AppTheme.spacingMedium)
                            .background(Color.white)
                            .cornerRadius(AppTheme.cornerRadiusSmall)
                            .overlay(
                                RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall)
                                    .stroke(focusedField == .confirmPassword ? AppTheme.accentCyan : Color.clear, lineWidth: 2)
                            )
                            
                            // Match indicator
                            if !confirmPassword.isEmpty {
                                HStack(spacing: 4) {
                                    Image(systemName: password == confirmPassword ? "checkmark.circle.fill" : "xmark.circle.fill")
                                        .font(.system(size: 12))
                                        .foregroundColor(password == confirmPassword ? AppTheme.accentCyan : Color.red.opacity(0.7))
                                    Text(password == confirmPassword ? "Passwords match" : "Passwords do not match")
                                        .font(.system(size: 12, weight: .regular, design: .rounded))
                                        .foregroundColor(password == confirmPassword ? AppTheme.textTertiary : Color.red.opacity(0.7))
                                }
                                .padding(.top, 6)
                            }
                        }
                        
                        // Create Account Button
                        Button(action: {}) {
                            Text("Create Account")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                        }
                        .buttonStyle(PrimaryButtonStyle())
                        .disabled(!isFormValid)
                        .opacity(isFormValid ? 1.0 : 0.6)
                        .padding(.top, AppTheme.spacingSmall)
                        
                        // Security info
                        HStack(spacing: 6) {
                            Image(systemName: "lock.shield.fill")
                                .font(.system(size: 14))
                                .foregroundColor(AppTheme.textTertiary)
                            Text("Your data is encrypted and HIPAA-compliant")
                                .font(.system(size: 13, weight: .regular, design: .rounded))
                                .foregroundColor(AppTheme.textTertiary)
                        }
                        .padding(.top, AppTheme.spacingSmall)
                        
                        // Terms
                        HStack(spacing: 4) {
                            Text("By signing up, you agree to our")
                                .font(.system(size: 13, weight: .regular, design: .rounded))
                                .foregroundColor(AppTheme.textSecondary)
                            
                            Button(action: {}) {
                                Text("Terms")
                                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white)
                            }
                            
                            Text("and")
                                .font(.system(size: 13, weight: .regular, design: .rounded))
                                .foregroundColor(AppTheme.textSecondary)
                            
                            Button(action: {}) {
                                Text("Privacy Policy")
                                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white)
                            }
                        }
                        .multilineTextAlignment(.center)
                        .padding(.top, AppTheme.spacingMedium)
                        
                        // Sign In Link
                        HStack(spacing: 4) {
                            Text("Already have an account?")
                                .font(.system(size: 15, weight: .regular, design: .rounded))
                                .foregroundColor(AppTheme.textSecondary)
                            
                            Button(action: {
                                showLogin = true
                            }) {
                                Text("Sign In")
                                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.top, AppTheme.spacingLarge)
                        .padding(.bottom, AppTheme.spacingXXLarge)
                    }
                    .padding(.horizontal, AppTheme.spacingXLarge)
                    .frame(maxWidth: 400)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationDestination(isPresented: $showLogin) {
            LoginView()
        }
    }
    
    private var isFormValid: Bool {
        !fullName.isEmpty &&
        !email.isEmpty &&
        !password.isEmpty &&
        !confirmPassword.isEmpty &&
        password == confirmPassword &&
        password.count >= 8
    }
}

#Preview {
    NavigationStack {
        SignUpView()
    }
}
