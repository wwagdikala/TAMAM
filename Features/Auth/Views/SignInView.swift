//
//  LoginView.swift
//  TODOApp
//
//  Created by Wagdi Kala on 29/12/2025.
//
import SwiftUI

struct SignInView: View {
    @State private var model = AuthModel()
    
    var body: some View {
        ZStack(alignment: .bottom) {
            VStack {
                Text("TAMAM")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                VStack (spacing: 12) {
                    TextField("Your Email", text: $model.email)
                        .padding(.horizontal, 16) // Only pad text horizontally
                        .frame(height: 55)        // 👈 FIX THE HEIGHT
                        .background(Color.gray.opacity(0.2)) // Apply color to the frame
                        .cornerRadius(.infinity)  // Round the corners
                    
                    // 2. Password Field (Use SecureField!)
                    SecureField("Password", text: $model.password)
                        .padding(.horizontal, 16)
                        .frame(height: 55)        // 👈 MATCH THE HEIGHT
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(.infinity)
                    
                    Button {
                        Task {
                            await model.login()
                        }
                    } label: {
                        Text("Log in")
                    }
//                    .disabled(model.email.isEmpty || model.password.isEmpty)
                    .buttonStyle(.primary)
                   
                    HStack {
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(.gray.opacity(0.3))
                        
                        // Middle Text
                        Text("OR")
                            .font(.footnote)
                            .foregroundColor(.gray)
                            .padding(.horizontal, 8) // Add space around the text
                        
                        // Right Line
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(.gray.opacity(0.3))
                    }
                    
                    Button {
                        
                    } label: {
                        HStack {
                            Image("google_logo")
                                .renderingMode(.original)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 20, height: 20)
                            Text("Continue With Google")
                        }
                    }
                    .buttonStyle(.outline)
                    
                    Button {
                        
                    } label: {
                        HStack {
                            Image(systemName: "apple.logo")
                            Text("Continue With Apple")
                        }
                    }
                    .buttonStyle(.secondary)
                    Spacer()
                    HStack {
                        Text("Don't have an account?")
                        Text("Sign-up")
                            .foregroundStyle(.blue)
                            .fontWeight(.bold)
                    }
                    .font(Font.system(size: 14))
                    
                }
                .padding(.horizontal, 16)
            }
            
            if let message = model.errorMessage {
                            Text(message)
                                .font(.footnote.bold())
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.red.opacity(0.8))
                                .cornerRadius(.infinity)
                                .padding(.horizontal)
                                .padding(.bottom, 10) // Float slightly above safe area
                                // 3. The Slide Animation
                                .transition(.move(edge: .bottom).combined(with: .opacity))
                                .zIndex(1) // Force it to be on top
                        }
        }
        .animation(.spring(), value: model.errorMessage)
    }
}

enum ButtonVariant {
    case primary
    case secondary
    case outline
}

struct AppButtonStyle: ButtonStyle {
    var variant: ButtonVariant
    
    // Define colors based on the variant
    private var backgroundColor: Color {
        switch variant {
        case .primary: return .blue
        case .secondary: return .black
        case .outline: return .clear // Transparent for outline
        }
    }
    
    private var foregroundColor: Color {
        switch variant {
        case .primary: return .white
        case .secondary: return .white // or .primary
        case .outline: return .black
        }
    }
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .frame(maxWidth: .infinity)
            .frame(height: 55)
            .background( backgroundColor)
            .foregroundColor(foregroundColor)
            .cornerRadius(.infinity)
            // 👇 Only add the border if it's the 'outline' type
            .overlay(
                RoundedRectangle(cornerRadius: .infinity)
                    .stroke(variant == .outline ? Color.black : Color.clear, lineWidth: 0.5)
            )
            // Standard Animation
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .opacity(configuration.isPressed ? 0.8 : 1.0)
            .animation(.easeInOut(duration: 0.2), value: configuration.isPressed)
    }
}

extension ButtonStyle where Self == AppButtonStyle {
    static var primary: AppButtonStyle { AppButtonStyle(variant: .primary) }
    static var secondary: AppButtonStyle { AppButtonStyle(variant: .secondary) }
    static var outline: AppButtonStyle { AppButtonStyle(variant: .outline) }
}

#Preview {
    SignInView()
}
