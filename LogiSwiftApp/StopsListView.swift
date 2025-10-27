//
//  StopsListView.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 17/10/2025.
//
import SwiftUI
import SwiftData

struct StopsListView: View {
    
    @Query(filter: #Predicate<Stop> { $0.route != nil }, sort: \Stop.latitude) var stops: [Stop]
    @State private var searchText: String = ""
    
    private let locationSearchURL = URL(string: "https://mylocation.org/")!

    var filteredStops: [Stop] {
        if searchText.isEmpty {
            return stops
        } else {
            return stops.filter {
                "\($0.latitude, default: "%.4f"), \($0.longitude, default: "%.4f")".localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.backgroundPrimary.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    
                    HStack {
                        Text("My Stops")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.textPrimary)
                        Spacer()
                    }
                    .padding(.top, 20)
                    .padding(.horizontal, 25)
                    
                    SearchBar(searchText: $searchText, placeholder: "Search For...")
                    
                    if filteredStops.isEmpty && searchText.isEmpty {
                        Spacer()
                        EmptyStateView(
                            title: "No stops available yet.",
                            message: "Your stops are going to show on this screen."
                        )
                        Spacer()
                    } else {
                        List {
                            ForEach(filteredStops) { stop in
                                NavigationLink(destination: StopDetailView(stop: stop)) {
                                    StopCardView(stop: stop)
                                }
                                .listRowBackground(Color.backgroundPrimary)
                                .listRowSeparator(.hidden)
                                .padding(.vertical, 4)
                            }
                        }
                        .listStyle(.plain)
                        .padding(.horizontal, 15)
                    }
                    
                    Spacer()
                    
                    Link(destination: locationSearchURL) {
                        Text("Search Location")
                            .font(.headline)
                            .foregroundColor(.backgroundPrimary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.textPrimary)
                            )
                    }
                    .frame(width: 200)
                    .padding(.bottom, 50)
                }
            }
            .navigationTitle("")
            .navigationBarHidden(true)
        }
    }
}

private struct StopCardView: View {
    let stop: Stop
    
    var statusColor: Color {
        stop.isDelivered ? .green : .blue
    }
    
    var statusText: String {
        stop.isDelivered ? "Delivered" : "Pending"
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                if let routeName = stop.route?.name {
                    Text("Route: \(routeName) - Stop \(stop.order)")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.textPrimary)
                }
                
                Text("Lat: \(stop.latitude, specifier: "%.4f"), Lon: \(stop.longitude, specifier: "%.4f")")
                    .font(.headline)
                    .foregroundColor(.textSecondary)
            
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

private struct EmptyStateView: View {
    let title: String
    let message: String
    
    var body: some View {
        VStack(spacing: 10) {
            Text(title)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.textPrimary)
            Text(message)
                .font(.subheadline)
                .foregroundColor(.textSecondary)
        }
        .multilineTextAlignment(.center)
        .padding(.horizontal, 40)
    }
}

private struct SearchBar: View {
    @Binding var searchText: String
    let placeholder: String
    
    var body: some View {
        HStack {
            TextField(placeholder, text: $searchText)
                .foregroundColor(.textPrimary)
                .submitLabel(.search)
                .padding(.leading, 15)
            
            Image(systemName: "magnifyingglass")
                .foregroundColor(.textSecondary)
                .padding(.trailing, 15)
        }
        .frame(height: 50)
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.gray.opacity(0.3))
        )
        .padding(.horizontal, 25)
        .padding(.vertical, 10)
    }
}

#Preview{
    StopsListView()
}
