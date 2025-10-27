//
//  RoutesListView.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 15/10/2025.
//
import SwiftUI
import SwiftData

struct RoutesListView: View {
    
    @Query(sort: \Route.name) var routes: [Route]
    @Environment(\.modelContext) private var modelContext
    
    @State private var showingAddRoute = false
    @State private var searchText: String = ""

    var filteredRoutes: [Route] {
        if searchText.isEmpty {
            return routes
        } else {
            return routes.filter {
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.routeDescription.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.backgroundPrimary.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    
                    HStack {
                        Text("My Delivery Routes") 
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.textPrimary)
                        Spacer()
                    }
                    .padding(.top, 20)
                    .padding(.horizontal, 25)
                    
                    SearchBar(searchText: $searchText, placeholder: "Search For...")
                   
                    if filteredRoutes.isEmpty {
                        Spacer()
                        EmptyStateView(
                            title: "No routes available yet.",
                            message: "Your routes are going to show on this screen."
                        )
                        Spacer()
                    } else {
                        List {
                            ForEach(filteredRoutes) { route in
                                NavigationLink(destination: RouteDetailView(route: route)) {
                                    RouteCardView(route: route)
                                }
                                .listRowBackground(Color.backgroundPrimary)
                                .listRowSeparator(.hidden)
                                .padding(.vertical, 4)
                            }
                            .onDelete(perform: deleteRoutes)
                        }
                        .listStyle(.plain)
                        .padding(.horizontal, 10)
                    }
                }
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button {
                            showingAddRoute = true
                        } label: {
                            Image(systemName: "plus")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundColor(.backgroundPrimary)
                                .frame(width: 60, height: 60)
                                .background(Color.textPrimary) .clipShape(Circle())
                        }
                        .padding(.trailing, 25)
                        .padding(.bottom, 25)
                    }
                }
            }
            .navigationTitle("")
            .navigationBarHidden(true)
            .sheet(isPresented: $showingAddRoute) {
                CreateNewRouteView()
            }
        }
    }
    
    private func deleteRoutes(offsets: IndexSet) {
        for index in offsets {
            let route = filteredRoutes[index]
            modelContext.delete(route)
        }
    }
}


private struct RouteCardView: View {
    let route: Route
    
    var progress: Double {
        guard !route.stops.isEmpty else { return 0 }
        let deliveredCount = route.stops.filter { $0.isDelivered }.count
        return Double(deliveredCount) / Double(route.stops.count)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(route.name)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.textPrimary)
                
                Spacer()
                
                Text(route.stops.isEmpty ? "No Stops" : "\(route.stops.count) Stops")
                    .font(.caption)
                    .foregroundColor(.textSecondary)
            }
            
            Text(route.routeDescription)
                .font(.subheadline)
                .lineLimit(1)
                .foregroundColor(.textSecondary)
            
            RouteProgressView(progress: progress)
        }
        .padding(.vertical, 8)
    }
}


private struct RouteProgressView: View {
    let progress: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text("Completion: \((progress * 100), specifier: "%.0f")%")
                .font(.caption2)
                .fontWeight(.medium)
                .foregroundColor(.textPrimary)
            
            ProgressView(value: progress)
                .progressViewStyle(LinearProgressViewStyle(tint: progress == 1.0 ? .green : .logiSwiftPrimary))
                .frame(height: 5)
                .clipShape(RoundedRectangle(cornerRadius: 3))
        }
        .padding(.top, 4)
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
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.gray.opacity(0.3))
        )
        .padding(.horizontal, 25)
        .padding(.vertical, 10)
    }
}

#Preview {
    RoutesListView()
        .modelContainer(for: [Route.self, Stop.self, Parcel.self, FarmingInput.self], inMemory: true)
}
