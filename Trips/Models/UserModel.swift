//
//  UserModel.swift
//  Trips
//
//  Created by Prashil Alva on 23/03/26.
//

import Foundation

// MARK: - Root
struct BookingsResponse: Decodable {
    let bookings: [Booking]
}

// MARK: - Booking
struct Booking: Decodable, Identifiable {
    let id: Int64
    let checkin: Date
    let checkout: Date
    let booker: Booker
    let hotel: Hotel
}

// MARK: - Booker
struct Booker: Decodable {
    let id: Int
    let firstName: String
    let lastName: String
}

// MARK: - Hotel
struct Hotel: Decodable {
    let id: Int64
    let cityName: String
    let name: String
    let heroImageUrl: URL
}
