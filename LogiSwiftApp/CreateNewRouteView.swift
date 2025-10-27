//
//  CreateNewRouteView.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 17/10/2025.
//
import SwiftUI
import SwiftData

struct CreateNewRouteView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss

    @State private var routeName: String = ""
    @State private var routeType: RouteType? = nil
    @State private var latitude: String = ""
    @State private var longitude: String = ""
    @State private var tempStops: [Stop] = []
    @State private var routeDescription: String = ""
    
    @State private var currentStop: Stop?
    @State private var showingAddItemsSheet = false
    
    @State private var isItemEntryComplete = false

    private func isStopValid() -> Bool {
        return Double(latitude) != nil && Double(longitude) != nil && routeType != nil
    }
    
    private var isSavable: Bool {
        !routeName.isEmpty && routeType != nil && !tempStops.isEmpty
    }
    
    private func createTemporaryStop() {
        guard isStopValid() else { return }
        
        let newStop = Stop(
            latitude: Double(latitude)!,
            longitude: Double(longitude)!,
            order: tempStops.count + 1
        )
        isItemEntryComplete = false
        currentStop = newStop
    }
    
    private func stopCompleted() {
        if currentStop != nil {
            isItemEntryComplete = true
        }
    }

    private func addStopToRoute() {
        if let stop = currentStop {
            tempStops.append(stop)
            latitude = ""
            longitude = ""
            currentStop = nil
            isItemEntryComplete = false
        }
    }

    private func saveRoute() {
        guard let type = routeType else { return }
        
        let newRoute = Route(
            name: routeName,
            routeDescription: routeDescription,
            type: type
        )
        
        newRoute.stops = tempStops
        
        dismiss()
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.backgroundPrimary.ignoresSafeArea()
                
                VStack(spacing: 20) {
                    HStack {
                        Text("Create New Route")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.textPrimary)
                        Spacer()
                        
                        Button {
                            saveRoute()
                        } label: {
                            Image(systemName: "square.and.arrow.down.fill")
                                .font(.title2)
                                .foregroundColor(isSavable ? .logiSwiftAccent : .gray)
                        }
                        .disabled(!isSavable)
                    }
                    .padding(.horizontal, 25)
                    
                    TextField("Route Name", text: $routeName)
                        .padding()
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(10)
                        .padding(.horizontal)

                    TextField("Route Description (Optional)", text: $routeDescription)
                        .padding()
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(10)
                        .padding(.horizontal)
                    
                    HStack {
                        Text("Item Type")
                            .foregroundColor(.textPrimary)
                        Spacer()
                        
                        Picker("Item Type", selection: $routeType) {
                            Text("Select Type").tag(nil as RouteType?)
                            ForEach(RouteType.allCases, id: \.self) { type in
                                Text(String(describing: type).capitalized).tag(type as RouteType?)
                            }
                        }
                        .pickerStyle(.menu)
                        .tint(.logiSwiftAccent)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.3))
                    .cornerRadius(10)
                    .padding(.horizontal)

                    Text("Add a Stop")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.textPrimary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 25)

                    TextField("Latitude", text: $latitude)
                        .padding()
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(10)
                        .padding(.horizontal)
                        .keyboardType(.decimalPad)
                        .onChange(of: latitude) { isItemEntryComplete = false }

                    TextField("Longitude", text: $longitude)
                        .padding()
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(10)
                        .padding(.horizontal)
                        .keyboardType(.decimalPad)
                        .onChange(of: longitude) { isItemEntryComplete = false }
                    
                    Button {
                        createTemporaryStop()
                        showingAddItemsSheet = true
                    } label: {
                        Text("Add Items")
                            .font(.headline)
                            .foregroundColor(.backgroundPrimary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(isStopValid() && !isItemEntryComplete ? Color.black : Color.gray)
                            )
                    }
                    .disabled(!isStopValid() || isItemEntryComplete)
                    .padding(.horizontal, 25)
                    
                    Button {
                        addStopToRoute()
                    } label: {
                        Text("Add Stop")
                            .font(.headline)
                            .foregroundColor(.backgroundPrimary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(isItemEntryComplete ? Color.black : Color.gray)
                            )
                    }
                    .disabled(!isItemEntryComplete)
                    .padding(.horizontal, 25)
                    
                    if !tempStops.isEmpty {
                        Text("Current Stops: \(tempStops.count)")
                            .font(.subheadline)
                            .foregroundColor(.textSecondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal, 25)
                    }

                    Spacer()
                }
            }
        }
        
        .sheet(isPresented: $showingAddItemsSheet, onDismiss: { stopCompleted() }) {
            if let stop = currentStop, let type = routeType {
                AddItemsView(itemType: type, stop: stop)
            }
        }
    }
}

#Preview {
    CreateNewRouteView()
        .modelContainer(for: [Route.self, Stop.self, Parcel.self, FarmingInput.self], inMemory: true)
}
