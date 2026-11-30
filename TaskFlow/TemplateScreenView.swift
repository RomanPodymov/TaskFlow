//
//  TemplateScreenView.swift
//  TaskFlow
//
//  Created by mac on 23.10.2026.
//

import SwiftUI
import TaskForm

struct TemplateScreenView: View {
    @State private var iconOnlyPrimary: Bool = false
    @State private var iconOnlySecondary: Bool = false
    @State private var arrayOfData: [DropdownCellModel] = [
        DropdownCellModel(icon: nil, text: "Default"),
        DropdownCellModel(icon: nil, text: "Destructive"),
        DropdownCellModel(icon: nil, text: "Disable")
    ]
    @State private var pickerDataPrimary: DropdownCellModel = DropdownCellModel(icon: nil, text: "Default")
    @State private var pickerDataSecondary: DropdownCellModel = DropdownCellModel(icon: nil, text: "Default")
    
    
    
    var body: some View {
            VStack(spacing: 40.0) {
                
                VStack(spacing: 24.0) {
                    HeaderView(iconOnly: $iconOnlyPrimary, headline: "Primary", subtitle: "IconOnly")
                    ButtonInfoView(iconOnly: $iconOnlyPrimary, arrayOfData: $arrayOfData, pickerData: $pickerDataPrimary, showingPrimary: true)
                }
                .zIndex(2)
                
                VStack(spacing: 24.0) {
                    HeaderView(iconOnly: $iconOnlySecondary, headline: "Secondary", subtitle: "IconOnly")
                    ButtonInfoView(iconOnly: $iconOnlySecondary, arrayOfData: $arrayOfData, pickerData: $pickerDataSecondary, showingPrimary: false)
                }
                .zIndex(1)
                
                SegmentPartView(controlData: SegmentModel(value: "Swift"), data: [
                    SegmentModel(value: "Swift"),
                    SegmentModel(value: "Kotlin"),
                    SegmentModel(value: "React"),
                ])
                
                Spacer()
            }
            .padding(.horizontal, 16.0)
        }
    }

struct HeaderView: View {
    let text = TextStyle()
    @Binding var iconOnly: Bool
    
    let headline: String
    let subtitle: String
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                text.h1(headline)
                text.s2(subtitle)
                    .foregroundStyle(Color("GreyDay"))
            }
            
            Spacer()
            
            Toggle("", isOn: $iconOnly)
                .labelsHidden()
                .toggleStyle(AppToggle())
        }
    }
}


struct ButtonInfoView: View {
    let text = TextStyle()
    @Binding var iconOnly: Bool
    @Binding var arrayOfData: [DropdownCellModel]
    @Binding var pickerData: DropdownCellModel
    
    let showingPrimary: Bool
    
    var body: some View {
        HStack {
            DropdownView(arrayOfData: arrayOfData, pickerData: pickerData, width: 128.0, isOnTop: false)
            
            Spacer()
            
            switch (pickerData.text, iconOnly) {
                case ("Default", false):
                    Button("Продолжить") {
                        print("Зарегисрированно нажатие")
                    }
                    .buttonStyle(AppButton(
                        appearance: .standard,
                        variant: showingPrimary ? .primary : .secondary,
                        iconOnly: false,
                        width: nil,
                        image: nil))
                case ("Default", true):
                    Button("Продолжить") {
                        print("Зарегисрированно нажатие")
                    }
                    .buttonStyle(AppButton(
                        appearance: .standard,
                        variant: showingPrimary ? .primary : .secondary,
                        iconOnly: true,
                        width: nil,
                        image: nil))
                case ("Destructive", false):
                    Button("Продолжить") {
                        print("Зарегисрированно нажатие")
                    }
                    .buttonStyle(AppButton(
                        appearance: .destructive,
                        variant: showingPrimary ? .primary : .secondary,
                        iconOnly: false,
                        width: nil,
                        image: nil))
                case ("Destructive", true):
                    Button("Продолжить") {
                        print("Зарегисрированно нажатие")
                    }
                    .buttonStyle(AppButton(
                        appearance: .destructive,
                        variant: showingPrimary ? .primary : .secondary,
                        iconOnly: true,
                        width: nil,
                        image: nil))
                case ("Disable", false):
                    Button("Продолжить") {
                        print("Зарегисрированно нажатие")
                    }
                    .buttonStyle(AppButton(
                        appearance: .standard,
                        variant: showingPrimary ? .primary : .secondary,
                        iconOnly: false,
                        width: nil,
                        image: nil))
                        .disabled(true)
                default:
                    Button("Продолжить") {
                        print("Зарегисрированно нажатие")
                    }
                    .buttonStyle(AppButton(
                        appearance: .standard,
                        variant: showingPrimary ? .primary : .secondary,
                        iconOnly: true,
                        width: nil,
                        image: nil))
                    .disabled(true)
                }
            }
        }
    }

struct SegmentPartView: View {
    let text = TextStyle()
    @State var controlData: SegmentModel
    @State var data: [SegmentModel]
    
    var body: some View {
        GeometryReader { geo in
            HStack {
                SegmentedControlView(controlData: $controlData,
                                     segmentsData: data,
                                     width: geo.size.width * 0.72)
                
                
                text.h4(controlData.value)
                    .foregroundStyle(Color("GreyDay"))
                    .frame(height: 44.0)
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 8.0)
                            .stroke()
                            .foregroundStyle(Color("GreyMorning"))
                    )
            }
        }
    }
}

#Preview {
    TemplateScreenView()
}
