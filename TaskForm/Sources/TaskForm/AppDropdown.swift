//
//  Dropdown.swift
//  TaskFlow
//
//  Created by mac on 29.10.2026.
//

import SwiftUI

public struct IconModel {
    public init(color: String, iconName: String) {
        self.color = color
        self.iconName = iconName
    }

    let color: String
    let iconName: String
}

public struct DropdownCellModel {
    public init(icon: IconModel?, text: String) {
        self.icon = icon
        self.text = text
    }

    let icon: IconModel?
    public let text: String
}

struct MenuView: View {
    let text = TextStyle()
    let pickerData: DropdownCellModel
    @Binding var width: CGFloat
    @Binding var isOn: Bool
    
    var body: some View {
        HStack {
            HStack {
                if pickerData.icon != nil {
                    Image(pickerData.icon?.iconName ?? "placeholder", bundle: .module)
                        .resizable()
                        .frame(width: 16.0, height: 16.0)
                        .foregroundStyle(Color(pickerData.icon?.color ?? "GreyMorning", bundle: .module))
                }
                
                text.p1(pickerData.text)
                
                Spacer()
            }
            .padding([.horizontal, .vertical], 8.0)
            
            ZStack {
                RoundedRectangle(cornerRadius: 4.0)
                    .foregroundStyle(Color(isOn ? "PrimaryDayEarly" : "PrimaryMorning", bundle: .module))
                    .frame(width: 24.0, height: 24.0)
                
                Image("arrowDown", bundle: .module)
                    .resizable()
                    .foregroundStyle(Color("PrimaryDay", bundle: .module))
                    .frame(width: 14.0, height: 14.0)
                    .rotationEffect(.degrees(isOn ? 180.0 : 0))
                    .animation(.spring, value: isOn)
            }
        }
        .padding(.trailing, 8.0)
        .frame(width: width, height: 40.0)
        .overlay(
            RoundedRectangle(cornerRadius: 8.0)
                .stroke()
                .foregroundStyle(Color(isOn ? "PrimaryDay" : "GreyMorning", bundle: .module))
        )
        
        .onTapGesture {
                isOn.toggle()
        }
    }
}


struct CellView: View {
    let text = TextStyle()
    @Binding var pickerData: DropdownCellModel
    @Binding var width: CGFloat
    @Binding var isOn: Bool
    @State var isTapped: Bool = false
    let data: DropdownCellModel

    
    var body: some View {
        HStack {
            if data.icon != nil {
                Image(data.icon?.iconName ?? "placeholder", bundle: .module)
                    .resizable()
                    .frame(width: 16.0, height: 16.0)
                    .foregroundStyle(Color(isTapped ? "PrimaryDay" : data.icon?.color ?? "GreyMorning", bundle: .module))
            }
                
                text.s3(data.text)
                    .foregroundStyle(Color(isTapped ? "PrimaryDay" : "GreyNight", bundle: .module))
                
                Spacer()
        }
        .padding(.leading, 8.0)
        .frame(width: width, height: 40.0)
        .background(
            Rectangle()
                .foregroundStyle(Color(isTapped ? "PrimaryMorning" : "GreyShine", bundle: .module))
        )
        
        .onTapGesture {
            isTapped.toggle()
            pickerData = data
            isOn = false
        }
    }
}

struct DropdownListView: View {
    let arrayOfData: [DropdownCellModel]
    @Binding var pickerData: DropdownCellModel
    @Binding var width: CGFloat
    @Binding var isOn: Bool
    
    var body: some View {
        if arrayOfData.count >= 5 {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    ForEach(0..<arrayOfData.count, id: \.self) { data in
                        CellView(pickerData: $pickerData, width: $width, isOn: $isOn, data: arrayOfData[data])
                    }
                }
            }
            .frame(width: width)
            .frame(height: 160.0)
            .overlay(
                RoundedRectangle(cornerRadius: 8.0)
                    .stroke()
                    .foregroundStyle(Color("GreyMorning", bundle: .module))
            )
            .background(Color("GreyShine", bundle: .module))
        } else {
            VStack(alignment: .leading, spacing: 0) {
                ForEach(0..<arrayOfData.count, id: \.self) { data in
                    CellView(pickerData: $pickerData, width: $width, isOn: $isOn, data: arrayOfData[data])
                }
            }
            .frame(width: width)
            .overlay(
                RoundedRectangle(cornerRadius: 8.0)
                    .stroke()
                    .foregroundStyle(Color("GreyMorning", bundle: .module))
            )
            .background(Color("GreyShine", bundle: .module))
        }
    }
}

public struct DropdownView: View {
    let arrayOfData: [DropdownCellModel]
    @State var pickerData: DropdownCellModel
    @State var isOn: Bool = false
    @State var width: CGFloat
    let isOnTop: Bool
    
    public init(arrayOfData: [DropdownCellModel], pickerData: DropdownCellModel, width: CGFloat, isOnTop: Bool) {
        self.arrayOfData = arrayOfData
        self._pickerData = State(initialValue: pickerData)
        self._width = State(initialValue: width)
        self.isOnTop = isOnTop
    }

    public var body: some View {
            MenuView(pickerData: pickerData, width: $width, isOn: $isOn)
            .overlay(alignment: isOnTop ? .bottom : .top) {
                    if isOn {
                        DropdownListView(arrayOfData: arrayOfData, pickerData: $pickerData, width: $width, isOn: $isOn)
                            .offset(y: isOnTop ? -48.0 : 48.0)
                    }
                }
            }
        }
