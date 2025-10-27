//
//  Route.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 17/10/2025.
//
import Foundation
import SwiftData

enum RouteType: Codable, CaseIterable {
    case parcel
    case farmingInput
}

@Model
final class Route {
    var name: String = ""
    var routeDescription: String = ""
    var status: String = "Pending"
    
    
    var type: RouteType = RouteType.parcel
    
    @Relationship(deleteRule: .cascade, inverse: \Stop.route)
    var stops: [Stop] = []

    init(name: String, routeDescription: String = "A new route.", status: String = "Pending", type: RouteType = RouteType.parcel) {
        self.name = name
        self.routeDescription = routeDescription
        self.status = status
        self.type = type
    }
    
    var isDelivered: Bool {
        !stops.isEmpty && stops.allSatisfy { $0.isDelivered }
    }
}
