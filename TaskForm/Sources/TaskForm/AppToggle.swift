//
//  AppToggle.swift
//  TaskFlow
//
//  Created by mac on 24.10.2026.
//

import SwiftUI

struct AppToggleView: View {
    @State private var isOn: Bool = false
    
    var body: some View {
        Toggle(isOn: $isOn) {
            Text("")
        }
        .toggleStyle(AppToggle())
        .labelsHidden()
    }
}

public struct AppToggle: ToggleStyle {
    @Environment(\.isEnabled) var isEnabled
    @State private var position: CGFloat = -12.0
    
    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 32.0)
                .frame(width: 60.0, height: 36.0)
                .foregroundStyle(defineBGColor(isOn: configuration.isOn))
                .animation(.spring, value: configuration.isOn)
            
            Circle()
                .frame(width: 28.0, height: 28.0)
                .foregroundStyle(isEnabled ? Color("GreyShine", bundle: .module) : Color("GreyMorning", bundle: .module))
                .offset(x: position)
        }
        .onTapGesture {
            configuration.isOn.toggle()
            
            if configuration.isOn {
                withAnimation(.spring(duration: 0.5)) {
                    position = 12.0
                }
            } else {
                withAnimation(.spring(duration: 0.5)) {
                    position = -12.0
                }
            }
        }
    }
    
    private func defineBGColor(isOn: Bool) -> Color {
        if isOn {
            return Color("PrimaryDay", bundle: .module)
        } else {
            return Color("GreyMorningEarly", bundle: .module)
        }
    }
}

#Preview {
    AppToggleView()
}
