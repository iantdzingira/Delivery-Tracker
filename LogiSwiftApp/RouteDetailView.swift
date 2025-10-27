//
//  RouteDetailView.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 16/10/2025.
//
import SwiftUI
import SwiftData

struct RouteDetailView: View {
    @Bindable var route: Route
    
    var progress: Double {
        guard !route.stops.isEmpty else { return 0 }
        let deliveredCount = route.stops.filter { $0.isDelivered }.count
        return Double(deliveredCount) / Double(route.stops.count)
    }

    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 10) {
                
                VStack(alignment: .leading, spacing: 15) {
                    Text(route.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.textPrimary)
                    
                    Text(route.routeDescription)
                        .font(.subheadline)
                        .foregroundColor(.textSecondary)
                        .padding(.bottom, 5)

                    RouteProgressView(progress: progress)
                }
                .padding(.horizontal, 25)
                
                Divider().padding(.horizontal)
                
                Text("Stops (\(route.stops.count))")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.textPrimary)
                    .padding(.horizontal, 25)
                
                if route.stops.isEmpty {
                    VStack {
                        Spacer()
                        Text("This route has no assigned stops yet.")
                            .font(.subheadline)
                            .foregroundColor(.textSecondary)
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    List {
                        ForEach(route.stops.sorted(by: { $0.order < $1.order })) { stop in
                            // Navigation to StopDetailView
                            NavigationLink(destination: StopDetailView(stop: stop)) {
                                RouteStopRowView(stop: stop)
                            }
                            .listRowBackground(Color.backgroundPrimary)
                            .listRowSeparator(.hidden)
                        }
                    }
                    .listStyle(.plain)
                    .padding(.horizontal, 15)
                }
            }
            .padding(.top, 20)
        }
        .navigationTitle("Route Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct RouteProgressView: View {
    let progress: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text("Progress: \((progress * 100), specifier: "%.0f")%")
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.textPrimary)
            
            ProgressView(value: progress)
                .progressViewStyle(LinearProgressViewStyle(tint: progress == 1.0 ? .green : .logiSwiftPrimary))
                .frame(height: 8)
                .clipShape(RoundedRectangle(cornerRadius: 4))
        }
    }
}

private struct RouteStopRowView: View {
    let stop: Stop
    
    var statusColor: Color {
        stop.isDelivered ? .green : .blue
    }
    
    var statusText: String {
        stop.isDelivered ? "Delivered" : "Pending"
    }

    var body: some View {
        HStack(alignment: .center, spacing: 15) {
            
            VStack {
                Text("#\(stop.order)")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.backgroundPrimary)
                    .frame(width: 25, height: 25)
                    .background(Color.logiSwiftPrimary)
                    .clipShape(Circle())
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Stop: \(stop.latitude, specifier: "%.4f"), \(stop.longitude, specifier: "%.4f")")
                    .font(.headline)
                    .foregroundColor(.textPrimary)
                
                HStack(spacing: 4) {
                    Image(systemName: stop.isDelivered ? "checkmark.circle.fill" : "clock.fill")
                    Text(statusText)
                }
                .font(.caption)
                .foregroundColor(statusColor)
            }
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.textSecondary)
        }
        .padding(.vertical, 8)
    }
}

