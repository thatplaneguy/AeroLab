//
//  NameEntrySheet.swift
//  AeroLab
//
//  Created by Pranav on 19/11/2025.
//

import SwiftUI

struct NameEntrySheet: View {
    @Binding var userName: String
    @Environment(\.dismiss) private var dismiss
    @State private var tempName: String = ""
    @State private var savePressed = false
    @State private var cancelPressed = false
    
    private let generator = UIImpactFeedbackGenerator(style: .medium)
    private let maxChars = 20
    
    var body: some View {
        VStack(spacing: 28) {
            
            Text("Enter Name")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.colorGunMetal)
            
            VStack(alignment: .leading, spacing: 6) {
                
                TextField("Your Name", text: $tempName)
                    .onChange(of: tempName) { newValue in
                        if newValue.count > maxChars {
                            tempName = String(newValue.prefix(maxChars))
                            generator.impactOccurred(intensity: 0.4)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 18)
                            .fill(Color.colorWhite.opacity(0.95))
                            .shadow(color: .black.opacity(0.05), radius: 10, y: 4)
                    )
                
                HStack {
                    Spacer()
                    Text("\(tempName.count) / \(maxChars)")
                        .font(.footnote.weight(.medium))
                        .foregroundColor(tempName.count >= maxChars - 2 ? .red.opacity(0.8) : .gray)
                }
                .padding(.trailing, 4)
                
            }
            .padding(.horizontal, 26)
            
            HStack(spacing: 18) {
                Button {
                    generator.impactOccurred()
                    cancelPressed = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        cancelPressed = false
                        dismiss()
                    }
                } label: {
                    Text("Cancel")
                        .fontWeight(.medium)
                        .foregroundColor(.colorGunMetal.opacity(0.85))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            Capsule()
                                .fill(Color.colorWhite)
                                .shadow(color: .black.opacity(0.06), radius: 5, y: 3)
                        )
                        .scaleEffect(cancelPressed ? 0.95 : 1)
                }
                .animation(.spring(response: 0.25, dampingFraction: 0.7), value: cancelPressed)
                
                Button {
                    savePressed = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        savePressed = false
                        
                        if !tempName.trimmingCharacters(in: .whitespaces).isEmpty {
                            userName = tempName
                        }
                        
                        generator.impactOccurred()
                        dismiss()
                    }
                } label: {
                    Text("Save")
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            Capsule()
                                .fill(Color.colorGreen)
                                .shadow(color: .black.opacity(0.15), radius: 5, y: 3)
                        )
                        .scaleEffect(savePressed ? 0.93 : 1)
                }
                .animation(.spring(response: 0.22, dampingFraction: 0.6), value: savePressed)
                .disabled(tempName.trimmingCharacters(in: .whitespaces).isEmpty)
                .opacity(tempName.trimmingCharacters(in: .whitespaces).isEmpty ? 0.5 : 1)
                
            }
            .padding(.horizontal, 26)
            
        }
        .padding(.vertical, 40)
        .onAppear { tempName = userName }
    }
}
