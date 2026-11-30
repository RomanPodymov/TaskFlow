//
//  TimeSelectorView.swift
//  TaskFlow
//
//  Created by mac on 13.11.2026.
//

import SwiftUI

struct TimeSelectorData {
    var arrayOfHourData: [DropdownCellModel] = []
    var arrayOfMinuteData: [DropdownCellModel] = []
    
    init() {
        for hour in 0..<24 {
            arrayOfHourData.append(
                DropdownCellModel(
                    icon: nil,
                    text: "\(hour) час.")
            )
        }
        
        for minute in 1...60 {
            arrayOfMinuteData.append(
                DropdownCellModel(
                    icon: nil,
                    text: "\(minute) мин.")
            )
        }
    }
}

struct TimeSelectorView: View {
    var body: some View {
        TimeSelectorSubView(title: "Начало")
            .zIndex(1)
        TimeSelectorSubView(title: "Конец")
            .zIndex(0)
    }
}

struct TimeSelectorSubView: View {
    let title: String
    let text = TextStyle()
    let data = TimeSelectorData()
    
    var body: some View {
        HStack {
            text.s2(title)
            
            Spacer()
            
            HStack {
                DropdownView(
                    arrayOfData: data.arrayOfHourData,
                    pickerData: DropdownCellModel(
                        icon: nil,
                        text: "-"),
                    width: 120.0,
                    isOnTop: false)
                
                VStack(spacing: 4.0) {
                    Circle()
                        .frame(width: 3.0, height: 3.0)
                        .foregroundStyle(Color("GreyDay", bundle: .module))
                    
                    Circle()
                        .frame(width: 3.0, height: 3.0)
                        .foregroundStyle(Color("GreyDay", bundle: .module))
                }
                
                DropdownView(
                    arrayOfData: data.arrayOfMinuteData,
                    pickerData: DropdownCellModel(
                        icon: nil,
                        text: "-"),
                    width: 120.0,
                    isOnTop: false)
            }
        }
    }
}

#Preview {
    TimeSelectorView()
}
