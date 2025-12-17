//
//  ArchivedEventsView.swift
//  Lateiva
//
//  Created by sanjithsethu on 28/11/21.
//

import SwiftUI

struct ArchivedEventsView: View {
    @Binding var events: [Event]
    @Binding var setsa: [ActivitySets]
    
    // Logic: Events before today
    var archivedEvents: [Event] {
         return (events
             .filter { $0.date < Date.now && !Calendar.current.isDateInToday($0.date) }
             .sorted { $0.date.timeIntervalSince1970 > $1.date.timeIntervalSince1970 }) 
     }
    
    func dateformmtter(date: Date) -> String{
        let formatter = DateFormatter()
        formatter.dateFormat = "hh:mm a"
        return formatter.string(from: date)
    }
    
    func secondDateformmtter(date: Date) -> String{
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMM d, yyyy"
        return formatter.string(from: date)
    }
    
    var body: some View {
        let groupByCategory = Dictionary(grouping: archivedEvents) { (device) in
            return secondDateformmtter(date: device.date)
        }
        
        List {
            ForEach(groupByCategory.sorted{$0.key.toDate().timeIntervalSince1970 > $1.key.toDate().timeIntervalSince1970}, id: \.key){ i, key in
                Section(header: Text(i)) {
                    ForEach(key) { event in
                        ZStack {
                            VStack(alignment:.leading){
                                HStack {
                                    Text(event.name)
                                        .font(.headline)
                                        .foregroundColor(Color(hue: 0.78, saturation: 1.0, brightness: 0.722))
                                    
                                    Spacer()
                                }
                                
                                Text(event.Location)
                                    .font(.subheadline)
                                    .foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))
                                
                                HStack{
                                    Text(dateformmtter(date: event.date))
                                        .font(.caption)
                                        .foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))
                                    
                                    Spacer()
                                }
                            }
                            .padding()
                            .background(Color(hue: 0.742, saturation: 0.149, brightness: 0.99))
                            .cornerRadius(20)
                        }
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                    }
                }
            }
        }
        .listStyle(PlainListStyle())
        .navigationTitle("Archived Events")
    }
}
