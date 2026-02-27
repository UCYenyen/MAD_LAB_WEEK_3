//
//  SignUpView.swift
//  0706012410005_Week3_Lab
//
//  Created by Bryan Fernando Dinata on 27/02/26.
//

import SwiftUI
struct SignUpView: View {
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var password = ""
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.green.opacity(0.7), Color.blue.opacity(0.7)]), startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Create an account").font(.title2).bold()
                
                Button(action: {}) {
                    HStack {
                        Image(systemName: "globe")
                        Text("Sign in with Google")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.3), lineWidth: 1))
                }.foregroundColor(.blue)
                
                Text("or").foregroundColor(.gray).font(.callout)
                
                HStack(spacing: 15) {
                    TextField("First Name", text: $firstName)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                    
                    TextField("Last Name", text: $lastName)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                }
                
                TextField("Email", text: $email)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                
                HStack {
                    SecureField("Password", text: $password)
                    Image(systemName: "eye")
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
                
                Button(action: {}) {
                    Text("Create account")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
                Text("Signing up means you agree to the Privacy Policy\nand Terms of Service.")
                    .font(.caption2)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.gray)
                
                HStack {
                    Text("Have an account?")
                    Text("Log in here").foregroundColor(.blue).bold()
                }.font(.footnote)
            }
            .padding(25)
            .background(Color.white)
            .cornerRadius(20)
            .padding(20)
        }
    }
}

#Preview {
    SignUpView()
}
