//
//  UserDetailsView.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 15/10/2025.
//

import SwiftUI

struct UserDetailsView: View {
    @Binding var onboardingComplete: Bool
    @Binding var currentPage: Int
    
    @State private var userType: String = "Manager"
    @State private var name: String = ""
    @State private var description: String = ""
    @State private var address: String = ""
    @State private var showingAlert = false
    
    let userTypes = ["Manager", "Driver"]
    
    var isSavable: Bool {
      
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !address.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    private func saveAndNavigate() {
        guard isSavable else {
            showingAlert = true
            return
        }
   
        print("Saving User Details: \(name), \(userType), \(address)")
      
        withAnimation {
            currentPage += 1
        }
    }
    
    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()
            
            VStack(spacing: 30) {
                
                Text("Add Your Details")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.textPrimary)
                    .padding(.top, 20)
                
                VStack(alignment: .leading) {
                    Text("User Type")
                        .font(.callout)
                        .foregroundColor(.textSecondary)
                    
                    HStack(spacing: 0) {
                        ForEach(userTypes, id: \.self) { type in
                            Button {
                                userType = type
                            } label: {
                                Text(type)
                                    .font(.headline)
                                    .foregroundColor(userType == type ? .black : .black)
                                    .padding(.vertical, 12)
                                    .frame(maxWidth: .infinity)
                                    .background(
                                        RoundedRectangle(cornerRadius: 15)
                                            .fill(userType == type ? Color.logiSwiftAccent.opacity(0.9) : Color.clear)
                                    )
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .background(
                        RoundedRectangle(cornerRadius: 25)
                            .stroke(Color.logiSwiftAccent, lineWidth: 4)
                    )
                }
                .padding(.horizontal, 30)
                
                VStack(spacing: 15) {
                    
                    TextField("Enter Name", text: $name)
                        .padding()
                        .background(Color.logiSwiftAccent.opacity(0.3))
                        .cornerRadius(10)
                    
                    TextEditor(text: $description)
                        .frame(maxWidth: .infinity,maxHeight: 150)
                        .padding(8)
                        .background(Color.logiSwiftAccent.opacity(0.5))
                        .cornerRadius(10)
                        .overlay(
                            Text(description.isEmpty ? "Add a short description..." : "")
                                .foregroundColor(.textSecondary)
                                .padding(.top, 15)
                                .padding(.leading, 15)
                                .allowsHitTesting(false), alignment: .topLeading
                        )
                    
                    TextField("Enter Address", text: $address)
                        .padding()
                        .background(Color.logiSwiftAccent.opacity(0.3))
                        .cornerRadius(10)
                      
                    
                    Spacer()
                    
                    Button {
                        saveAndNavigate()
                    } label: {
                        Text("Next")
                            .font(.headline)
                            .foregroundColor(.backgroundPrimary)
                            .frame(maxWidth: 260)
                            .padding(.vertical, 15)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(isSavable ? Color.logiSwiftAccent.opacity(0.9) : Color.gray.opacity(0.5))
                            )
                    }
                    .padding(.bottom, 20)
                    .alert("Missing Details", isPresented: $showingAlert) {
                        Button("OK", role: .cancel) { }
                    } message: {
                        Text("Please enter your Name and Address before continuing.")
                    }
                }
            }
        }
    }
}

#Preview {
    @State var isComplete = false
    @State var page = 2
    return UserDetailsView(onboardingComplete: $isComplete, currentPage: $page)
}
