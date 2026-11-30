//
//  TextFiledView.swift
//  TaskFlow
//
//  Created by mac on 10.11.2026.
//

import SwiftUI

struct TextFieldPreviewView: View {
    @State var label: String = ""
    
    var body: some View {
        VStack {
            AppTextField(
                title: "Название задачи",
                icon: "placeholder",
                label: $label
            )
        }
        .padding(.horizontal, 16.0)
    }
}

struct AppTextField: View {
    let title: String
    let icon: String?
    @Binding var label: String
    
    @FocusState var isFocused: Bool
    
    var body: some View {
        TextField("", text: $label)
            .focused($isFocused)
            .font(Font.custom("Onest-Medium", size: 14.0))
            .offset(y: 10.0)
            .offset(x: icon == nil ? 0 : 36.0)
            .frame(height: 56.0)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 16.0)
        .background(
            ZStack {
                HStack(spacing: 12.0) {
                    if icon != nil {
                        Image(icon ?? "placeholder", bundle: .module)
                            .resizable()
                            .foregroundStyle(Color("GreyNight", bundle: .module))
                            .frame(width: 24.0, height: 24.0)
                            .scaledToFit()
                    }
                    
                    Text(title)
                        .font(Font.custom("Onest-Regular", size: 12.0))
                        .foregroundStyle(Color("GreyDay", bundle: .module))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.bottom, definePadding(label: label, focused: isFocused))
                }
                .padding(.leading, 16.0)
                
                RoundedRectangle(cornerRadius: 12.0)
                    .stroke()
                    .foregroundStyle(Color(isFocused ? "PrimaryDay" : "GreyMorning", bundle: .module))
            }
        )
        .animation(.spring(), value: isFocused)
    }
    
    private func definePadding(label: String, focused: Bool) -> CGFloat {
        
        switch (label, focused) {
        case ("", false):
            return 0
        default:
            return 18.0
        }
    }
}


#Preview {
    TextFieldPreviewView()
}
