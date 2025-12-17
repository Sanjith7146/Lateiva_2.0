//
//  TimingGuidelinesView.swift
//  Lateiva
//
//  Created by sanjithsethu on 28/11/21.
//

import SwiftUI

struct TimeSpentVC: View {
    var activitySet: ActivitySets
    var availableMinutes: Int
    var startTime: Date
    
    // Core Logic: Min Time + Weighted Surplus
    func calculateTime() -> [Activity: Int] {
        let allActivities = activitySet.activities
        let totalMinTime = allActivities.reduce(0) { $0 + $1.minTime }
        let surplus = max(0, availableMinutes - totalMinTime)
        
        // Define weights for priorities
        let weights: [String: Double] = [
            "Very High Priority": 5.0,
            "High Priority": 4.0,
            "Medium Priority": 3.0,
            "Low Priority": 2.0,
            "Very Low Priority": 1.0
        ]
        
        let totalWeight = allActivities.reduce(0.0) { $0 + (weights[$1.Priority] ?? 1.0) }
        
        var allocation: [Activity: Int] = [:]
        
        // Distribute surplus
        for activity in allActivities {
            let base = activity.minTime
            let weight = weights[activity.Priority] ?? 1.0
            let share = totalWeight > 0 ? (weight / totalWeight) * Double(surplus) : 0
            allocation[activity] = base + Int(share)
        }
        
        return allocation
    }
    
    var body: some View {
        let allocation = calculateTime()
        let totalMinTime = activitySet.activities.reduce(0) { $0 + $1.minTime }
        let isInsufficient = availableMinutes < totalMinTime
        
        VStack {
            Text("Your Plan")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))
                .padding(.top)
            
            Text("Total Time Available: \(availableMinutes) mins")
                .font(.headline)
                .foregroundColor(.gray)
                .padding(.bottom)
            
            if isInsufficient {
                VStack {
                    Text("⚠️ Not Enough Time!")
                        .font(.headline)
                        .foregroundColor(.white)
                    Text("You need at least \(totalMinTime) mins.")
                        .font(.subheadline)
                        .foregroundColor(.white)
                    
                    if let suggestedDate = Calendar.current.date(byAdding: .minute, value: -(totalMinTime - availableMinutes), to: startTime) {
                        Text("Start at: \(suggestedDate.formatted(date: .omitted, time: .shortened))")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.top, 2)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.red.opacity(0.8))
                .cornerRadius(12)
                .padding(.horizontal)
            }
            
            List {
                ForEach(activitySet.activities.sorted {
                    let weights: [String: Int] = [
                        "Very High Priority": 5,
                        "High Priority": 4,
                        "Medium Priority": 3,
                        "Low Priority": 2,
                        "Very Low Priority": 1
                    ]
                    return (weights[$0.Priority] ?? 0) > (weights[$1.Priority] ?? 0)
                }) { activity in
                    HStack {
                        // Icon based on Priority
                        if activity.Priority == "Very High Priority" {
                            Image(systemName: "exclamationmark.circle.fill")
                                .foregroundColor(.red)
                                .font(.title2)
                        } else if activity.Priority == "High Priority" {
                            Image(systemName: "exclamationmark.circle")
                                .foregroundColor(.orange)
                                .font(.title2)
                        } else if activity.Priority == "Medium Priority" {
                            Circle()
                                .fill(Color.yellow)
                                .frame(width: 20, height: 20)
                        } else if activity.Priority == "Low Priority" {
                            Image(systemName: "arrow.down.circle")
                                .foregroundColor(.blue)
                                .font(.title2)
                        } else {
                            Image(systemName: "arrow.down.circle.fill")
                                .foregroundColor(.gray)
                                .font(.title2)
                        }
                        
                        VStack(alignment: .leading) {
                            Text(activity.name1)
                                .font(.headline)
                                .foregroundColor(Color(hue: 0.78, saturation: 1.0, brightness: 0.722)) // Consistent Purple Text
                            
                            Text("\(activity.Priority) • Min: \(activity.minTime)m")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        Text("\(allocation[activity] ?? 0) min")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))
                    }
                    .padding()
                    .background(Color(hue: 0.742, saturation: 0.149, brightness: 0.99)) // Purple Card Background
                    .cornerRadius(20)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                }
            }
            .listStyle(PlainListStyle())
        }
        .background(Color.white) // Ensure full view background is white
    }
}

struct TimeSpentVC_Previews: PreviewProvider {
    static var previews: some View {
        TimeSpentVC(activitySet: ActivitySets(name: "Sample", activities: []), availableMinutes: 60, startTime: Date())
    }
}
