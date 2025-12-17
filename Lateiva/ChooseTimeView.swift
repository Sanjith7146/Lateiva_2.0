//
//  ChooseTimeView.swift
//  Lateiva
//
//  Created by sanjithsethu on 28/11/21.
//

import SwiftUI

struct startTimeVC: View {
    
    @Binding var setsa: [ActivitySets]
    
    // State
    @State private var startReadyDate = Date()
    @State private var leaveHouseDate = Date()
    
    // Logic
    var timeDiff: Int {
        let calendar = Calendar.current
        // Strip seconds/nanoseconds to ensure "07:23:45" and "08:23:10" are treated as "07:23:00" and "08:23:00"
        let startComponents = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: startReadyDate)
        let endComponents = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: leaveHouseDate)
        
        guard let start = calendar.date(from: startComponents),
              let end = calendar.date(from: endComponents) else {
            return 0
        }
        
        let diff = calendar.dateComponents([.minute], from: start, to: end).minute ?? 0
        return diff
    }
    
    // Init wrapper
    init(setsa: Binding<[ActivitySets]>) {
        self._setsa = setsa
    }
    
    var body: some View {
        Form {
            Section(header: Text("Plan Your Time")) {
                VStack(alignment: .leading) {
                    Text("Start Getting Ready")
                        .font(.headline)
                        .foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))
                    DatePicker("", selection: $startReadyDate, displayedComponents: .hourAndMinute)
                        .datePickerStyle(WheelDatePickerStyle())
                        .labelsHidden()
                }
                .padding(.vertical)
                
                VStack(alignment: .leading) {
                    Text("Leave House By")
                        .font(.headline)
                        .foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))
                    
                    if timeDiff < 0 {
                        Text("(Next Day)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    DatePicker("", selection: $leaveHouseDate, displayedComponents: .hourAndMinute)
                        .datePickerStyle(WheelDatePickerStyle())
                        .labelsHidden()
                }
                .padding(.vertical)
            }
            
            Section {
                 if timeDiff <= 0 {
                     Text("Please ensure 'Leave House' time is after 'Start' time.")
                         .foregroundColor(.red)
                 } else {
                     HStack {
                         Text("Available Time:")
                         Spacer()
                         Text("\(timeDiff) mins")
                             .bold()
                     }
                 }
            }
            
            Section {
                NavigationLink(destination: chooseActivitySetVC(set: $setsa, timeDiff: timeDiff, startTime: startReadyDate)) {
                    HStack {
                        Spacer()
                        Text("Continue")
                            .font(.headline)
                            .foregroundColor(.white)
                        Spacer()
                    }
                }
                .disabled(timeDiff <= 0)
                .listRowBackground(timeDiff > 0 ? Color(red: 0.42, green: 0.12, blue: 0.53) : Color.gray)
            }
        }
        .navigationTitle("Time Setup")
    }
    
    struct startTimeVC_Previews: PreviewProvider {
        static var previews: some View {
            startTimeVC(setsa: .constant([]))
        }
    }
}
