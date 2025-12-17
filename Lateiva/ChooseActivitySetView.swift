//
//  ChooseActivitySetView.swift
//  Lateiva
//
//  Created by sanjithsethu on 28/11/21.
//

import SwiftUI

struct chooseActivitySetVC: View {
    
    @Binding var set: [ActivitySets]
    var timeDiff: Int
    var startTime: Date
    @State var showAlert = false
    
    var body: some View {
        VStack(alignment:.leading){
            Text("Choose which set of activities would you like to use to get ready.")
                .foregroundColor(Color(red: 0.4235294117647059, green: 0.11764705882352941, blue: 0.5254901960784314))
                .font(.system(size: 18))
                .padding(.horizontal)
                .lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
            
            List(set) { set in
                ZStack {
                    NavigationLink(destination: TimeSpentVC(activitySet: set, availableMinutes: timeDiff, startTime: startTime)) {
                        EmptyView()
                    }
                    .opacity(0)
                    
                    HStack {
                        VStack(alignment:.leading){
                            Text(set.name)
                                .font(.system(size: 20))
                                .foregroundColor(Color(red: 0.4235294117647059, green: 0.11764705882352941, blue: 0.5254901960784314))
                                .fontWeight(.semibold)
                                .padding(.vertical)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))
                    }
                    .padding()
                    .background(Color(hue: 0.742, saturation: 0.149, brightness: 0.99))
                    .cornerRadius(20)
                }
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
            .listStyle(PlainListStyle())
        }.navigationBarTitle("Activity Sets")
            .foregroundColor(Color(red: 0.4235294117647059, green: 0.11764705882352941, blue: 0.5254901960784314))
    }
}

struct chooseActivitySetVC_Previews: PreviewProvider {
    static var previews: some View {
        chooseActivitySetVC(set: .constant([]), timeDiff: 0, startTime: Date()).preferredColorScheme(.light)
    }
}
