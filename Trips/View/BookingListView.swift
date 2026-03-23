//
//  BookingListView.swift
//  Trips
//
//  Created by Prashil Alva on 23/03/26.
//

import SwiftUI
import BookingUI

struct BookingListView: View {
    @StateObject var bookingsVm: BookingHomeViewModel
    
    init(bookingsVm: BookingHomeViewModel) {
        _bookingsVm = StateObject(wrappedValue: bookingsVm)
    }
    
    //    VStack(alignment: .leading) {
    //        Text("Trips to \(booking.cities.joined(separator: ","))")
    //
    //        HStack {
    //            Text(bookingsVm.getFormattedDate(for:booking.checkin) )
    //            Text(bookingsVm.getFormattedDate(for:booking.checkout) )
    //        }
    //    }
    var body: some View {
        VStack {
            ScrollView {
                HStack {
                    Text("Upcoming")
                    Spacer()
                }
                ForEach(bookingsVm.upcomingBookings) { booking in
                    VStack(alignment: .leading) {
                        Text("Trips to \(booking.cities.joined(separator: ","))")
                
                        HStack {
                            Text(bookingsVm.getFormattedDate(for:booking.checkin) )
                            Text(bookingsVm.getFormattedDate(for:booking.checkout) )
                        }
                    }
                }
                Divider()
                HStack {
                    Text("Past")
                    Spacer()
                }
                ForEach(bookingsVm.pastBookings) { booking in
                        VStack(alignment: .leading) {
                            Text("Trips to \(booking.cities.joined(separator: ","))")
                    
                            HStack {
                                Text(bookingsVm.getFormattedDate(for:booking.checkin) )
                                Text(bookingsVm.getFormattedDate(for:booking.checkout) )
                            }
                        }
                }
                

            }
        }
        .task {
           await self.bookingsVm.fetchBookings(userId: 899848)
        }
    }
}

//#Preview {
//    @
//    BookingListView()
//}
