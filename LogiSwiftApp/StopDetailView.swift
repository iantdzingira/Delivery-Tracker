//
//  StopDetailView.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 17/10/2025.
//


import SwiftUI
import SwiftData

struct StopDetailView: View {
    @Bindable var stop: Stop
    @Environment(\.modelContext) private var modelContext

    private var statusText: String {
        stop.isDelivered ? "DELIVERED" : "PENDING"
    }
    
    private var statusColor: Color {
        stop.isDelivered ? .green : .blue
    }

    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 0) {
                
                VStack(alignment: .leading, spacing: 15) {
                    HStack {
                        Image(systemName: stop.isDelivered ? "checkmark.circle.fill" : "clock.fill")
                            .foregroundColor(statusColor)
                            .font(.title)
                        
                        Text(statusText)
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(statusColor)
                    }
                    
                    Text("Location Coordinates")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.textPrimary)
                    
                    Text("\(stop.latitude, specifier: "%.6f"), \(stop.longitude, specifier: "%.6f")")
                        .font(.body)
                        .foregroundColor(.textSecondary)
                    
                    Divider()
                }
                .padding(.horizontal)
                .padding(.bottom, 10)
                
                let totalItems = (stop.parcels?.count ?? 0) + (stop.farmingInputs?.count ?? 0)
                
                Text("Items (\(totalItems))")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.textPrimary)
                    .padding(.horizontal)
                    .padding(.bottom, 5)
                
                if totalItems > 0 {
                    List {
                        ForEach(stop.parcels ?? []) { parcel in
                            ItemRowView(
                                name: parcel.name,
                                details: "Weight: \(parcel.weight, default: "%.1f") kg",
                                icon: "box.truck.fill"
                            )
                        }
                        
                        ForEach(stop.farmingInputs ?? []) { input in
                            ItemRowView(
                                name: input.name,
                                details: "Quantity: \(input.quantity)",
                                icon: "leaf.fill"
                            )
                        }
                        .listRowBackground(Color.backgroundPrimary)
                        .listRowSeparator(.hidden)
                    }
                    .listStyle(.plain)
                } else {
                    Text("No items are currently assigned to this stop.")
                        .foregroundColor(.textSecondary)
                        .padding(.horizontal)
                }

                Spacer()
                
                Button {
                    stop.isDelivered.toggle()
                    if stop.route?.isDelivered ?? false {
                        stop.route?.status = "Delivered"
                    } else if !stop.isDelivered {
                        stop.route?.status = "In Transit"
                    }
                } label: {
                    Text(stop.isDelivered ? "Undo Delivery" : "Mark as Delivered")
                        .font(.headline)
                        .foregroundColor(.backgroundPrimary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(stop.isDelivered ? Color.orange : Color.green)
                        )
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
        .navigationTitle("Stop Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct ItemRowView: View {
    let name: String
    let details: String
    let icon: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.logiSwiftAccent)
                .font(.title2)
            
            VStack(alignment: .leading) {
                Text(name)
                    .font(.headline)
                    .foregroundColor(.textPrimary)
                Text(details)
                    .font(.caption)
                    .foregroundColor(.textSecondary)
            }
            Spacer()
            
        }
        .padding(.vertical, 5)
    }
}

#Preview {
    let mockRoute = Route(name: "Test Route", type: .parcel)
    let mockStop = Stop(
        latitude: 34.05, 
        longitude: -118.25, 
        isDelivered: false,
        route: mockRoute,
        parcels: [Parcel(name: "Large Box", weight: 15.2)],
        farmingInputs: [FarmingInput(name: "Fertilizer Bags", quantity: 5)]
    )

    return NavigationStack {
        StopDetailView(stop: mockStop)
    }
    .modelContainer(for: [Route.self, Stop.self, Parcel.self, FarmingInput.self])
}
