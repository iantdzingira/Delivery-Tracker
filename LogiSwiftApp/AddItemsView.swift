//
//  AddItemsView.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 17/10/2025.
//
import SwiftUI
import SwiftData

struct AddItemsView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) private var modelContext
    
    var itemType: RouteType
    @Bindable var stop: Stop
    
    @State private var itemName: String = ""
    @State private var weight: String = ""
    @State private var quantity: Int = 1
    
    @State private var showingSaveAlert = false
    
    var isSavable: Bool {
        guard !itemName.isEmpty else { return false }
        
        switch itemType {
        case .parcel:
            return Double(weight) != nil && Double(weight)! > 0
        case .farmingInput:
            return quantity > 0
        }
    }
    
    private func saveItem() {
        guard isSavable else {
            showingSaveAlert = true
            return
        }
        
        switch itemType {
        case .parcel:
            let newParcel = Parcel(
                name: itemName,
                weight: Double(weight) ?? 0.0,
                stop: stop
            )
            modelContext.insert(newParcel)
            stop.parcels
        case .farmingInput:
            let newFarmingInput = FarmingInput(
                name: itemName,
                quantity: quantity,
                stop: stop
            )
            modelContext.insert(newFarmingInput)
            stop.farmingInputs
        }
        
        itemName = ""
        weight = ""
        quantity = 1
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.backgroundPrimary.ignoresSafeArea()
                
                VStack(spacing: 20) {
                    HStack {
                        Text("Add your \(String(describing: itemType).lowercased())")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.textPrimary)
                        Spacer()
                        
                        Button("Done") {
                            dismiss()
                        }
                    }
                    .padding(.horizontal, 25)
                    
                    TextField("Item Name", text: $itemName)
                        .padding()
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(10)
                        .padding(.horizontal)
                    
                    if itemType == .parcel {
                        TextField("Weight in KGs", text: $weight)
                            .padding()
                            .background(Color.gray.opacity(0.3))
                            .cornerRadius(10)
                            .padding(.horizontal)
                            .keyboardType(.decimalPad)
                            .onAppear {
                                quantity = 1
                            }
                    }
                    
                    if itemType == .farmingInput {
                        HStack {
                            Text("Quantity")
                                .foregroundColor(.textPrimary)
                            
                            Spacer()
                            
                            Picker("Quantity", selection: $quantity) {
                                ForEach(1..<101) { num in
                                    Text("\(num)").tag(num)
                                }
                            }
                            .pickerStyle(.menu)
                            .tint(.logiSwiftAccent)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(10)
                        .padding(.horizontal)
                        .onAppear {
                            weight = ""
                        }
                    }
                    
                    Button {
                        saveItem()
                    } label: {
                        Text("Save Item")
                            .font(.headline)
                            .foregroundColor(.backgroundPrimary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(isSavable ? Color.logiSwiftAccent : Color.gray)
                            )
                    }
                    .disabled(!isSavable)
                    .padding(.horizontal, 25)
                    
                    Spacer()
                }
                .padding(.top, 20)
            }
            .alert("Missing Details", isPresented: $showingSaveAlert) {
                Button("OK") {}
            } message: {
                Text("Please provide an item name and a valid positive value for weight or quantity.")
            }
        }
    }
}
