import SwiftUI
import BookingService

@main
struct TripsApp: App {
    var body: some Scene {
        WindowGroup {
            BookingListView(bookingsVm: BookingHomeViewModel(bookingService: BookingUIService(network: BookingService.Network())))
        }
    }
}
