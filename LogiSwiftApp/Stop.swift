//
//  Stop.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 17/10/2025.
//


import Foundation
import SwiftData

@Model
final class Stop {
    var latitude: Double
    var longitude: Double
    var isDelivered: Bool = false
    var order: Int = 0
    var route: Route?

    @Relationship(deleteRule: .cascade, inverse: \Parcel.stop)
    var parcels: [Parcel]?
    
    @Relationship(deleteRule: .cascade, inverse: \FarmingInput.stop)
    var farmingInputs: [FarmingInput]?

    init(latitude: Double, longitude: Double, isDelivered: Bool = false, order: Int = 0, route: Route? = nil, parcels: [Parcel]? = nil, farmingInputs: [FarmingInput]? = nil) {
        self.latitude = latitude
        self.longitude = longitude
        self.isDelivered = isDelivered
        self.order = order
        self.route = route
        self.parcels = parcels
        self.farmingInputs = farmingInputs
    }
}
