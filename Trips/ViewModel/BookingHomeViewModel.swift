//
//  BookingHomeViewModel.swift
//  Trips
//
//  Created by Prashil Alva on 23/03/26.
//

import Foundation

struct ChainedBookings: Identifiable {
    let id: String
    let cities: [String]
    let checkin: Date
    let checkout: Date
}

@MainActor
class BookingHomeViewModel: ObservableObject {
    private let bookingService: BookingUIServiceProtocol
    @Published var chainedBookings: [ChainedBookings] = []
    @Published var pastBookings: [ChainedBookings] = []
    @Published var upcomingBookings: [ChainedBookings] = []
    
    private var dateFormatter: DateFormatter
    
    init(bookingService: BookingUIServiceProtocol) {
        self.bookingService = bookingService
        
        dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
    }
    
    func fetchBookings(userId: Int) async {
        do {
            let bookingResponse = try await bookingService.fetchBookings(userId: userId)
            
            if let jsonString = String(data: bookingResponse, encoding: .utf8) {
                print(jsonString)
            }
            
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            
            let bookingData = try decoder.decode(BookingsResponse.self, from: bookingResponse)
            
            self.getChainedBookings(for: bookingData.bookings)
            
            //print(bookingData.bookings)
        } catch {
            print(error.localizedDescription)
        }
    }
    
    func getChainedBookings(for bookings: [Booking]){
        guard bookings.count > 1 else { return }
        let sortedBookings = bookings.sorted {
            $0.checkin < $1.checkin
        }
        var chainedTripEnteries: [ChainedBookings] = []
        var currentCheckinDate: Date = sortedBookings[0].checkin
        var currentCheckoutDate: Date = sortedBookings[0].checkout
        var cities: [String] = [sortedBookings[0].hotel.cityName]
        
        for bookingIndex in 1..<sortedBookings.count {
            if Calendar.current.isDate(currentCheckoutDate, inSameDayAs: sortedBookings[bookingIndex].checkin) {
                currentCheckoutDate = sortedBookings[bookingIndex].checkout
                if cities.last == sortedBookings[bookingIndex].hotel.cityName { continue }
                cities.append(sortedBookings[bookingIndex].hotel.cityName)
            } else {
                chainedTripEnteries.append(ChainedBookings(id: UUID().uuidString, cities: cities, checkin: currentCheckinDate, checkout: currentCheckoutDate))
                currentCheckinDate = sortedBookings[bookingIndex].checkin
                currentCheckoutDate = sortedBookings[bookingIndex].checkout
                cities = [sortedBookings[bookingIndex].hotel.cityName]
            }
        }
        chainedTripEnteries.append(ChainedBookings(id: UUID().uuidString, cities: cities, checkin: currentCheckinDate, checkout: currentCheckoutDate))
        self.segregateBookings(for: chainedTripEnteries)
    }
    
    func segregateBookings(for bookings: [ChainedBookings]) {
        for booking in bookings {
            if booking.checkout < Date() {
                pastBookings.append(booking)
            } else {
                upcomingBookings.append(booking)
            }
            
        }
        pastBookings = pastBookings.sorted { $0.checkout > $1.checkout }
        upcomingBookings = upcomingBookings.sorted { $0.checkout > $1.checkout }
    }
    
    func getFormattedDate(for date: Date) -> String {
        self.dateFormatter.string(from: date)
    }

}
