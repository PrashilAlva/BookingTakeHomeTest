//
//  BookingUIService.swift
//  Trips
//
//  Created by Prashil Alva on 23/03/26.
//

import Foundation
import BookingService

protocol BookingUIServiceProtocol {
    func fetchBookings(userId: Int) async throws -> Data
}

struct BookingUIService: BookingUIServiceProtocol {
    private let network: BookingService.Network
    
    init(network: BookingService.Network) {
        self.network = network
    }
    
    func fetchBookings(userId: Int) async throws -> Data {
        try await self.network.fetchBookings(userId: userId)
    }
}

//struct MockBookingUIService: BookingUIServiceProtocol {
//    func fetchBookings(userId: Int) async throws -> Data {
//        "{ \"bookings\" }"
//    }
//}


