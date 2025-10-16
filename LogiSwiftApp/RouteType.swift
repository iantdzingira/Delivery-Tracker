//
//  RouteType.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 15/10/2025.
//

import SwiftData
import Foundation

enum RouteType: String, Codable {
    case parcel = "Parcel"
    case farmingInput = "Farming Input"
    case none = "None"
}

@Model
final class Route {

    var name: String
    var type: RouteType
    var status: String // "Pending", "In Transit", "Delivered"
    var totalDistance: Double
    var lastActive: Date

    @Relationship(deleteRule: .cascade)
    var stops: [Stop]?

    init(name: String = "", type: RouteType = .none, status: String = "Pending", totalDistance: Double = 0.0, lastActive: Date = Date.now, stops: [Stop]? = []) {
        self.name = name
        self.type = type
        self.status = status
        self.totalDistance = totalDistance
        self.lastActive = lastActive
        self.stops = stops
    }
   
    var isDelivered: Bool {
        return stops?.allSatisfy { $0.isDelivered } ?? false
    }
}

@Model
final class Stop {

    var latitude: Double
    var longitude: Double
    var isDelivered: Bool

    var route: Route?

    @Relationship(deleteRule: .cascade)
    var parcels: [Parcel]?

    @Relationship(deleteRule: .cascade)
    var farmingInputs: [FarmingInput]?

    init(latitude: Double = 0.0, longitude: Double = 0.0, isDelivered: Bool = false, route: Route? = nil, parcels: [Parcel]? = [], farmingInputs: [FarmingInput]? = []) {
        self.latitude = latitude
        self.longitude = longitude
        self.isDelivered = isDelivered
        self.route = route
        self.parcels = parcels
        self.farmingInputs = farmingInputs
    }
}

@Model
final class Parcel {
    var name: String
    var weight: Double // Example attribute for Parcels
    
    var stop: Stop?

    init(name: String = "", weight: Double = 0.0, stop: Stop? = nil) {
        self.name = name
        self.weight = weight
        self.stop = stop
    }
}

@Model
final class FarmingInput {
    var name: String
    var quantity: Int 
    
    var stop: Stop?

    init(name: String = "", quantity: Int = 0, stop: Stop? = nil) {
        self.name = name
        self.quantity = quantity
        self.stop = stop
    }
}
