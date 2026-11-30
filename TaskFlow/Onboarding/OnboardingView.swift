//
//  View.swift
//  TaskFlow
//
//  Created by mac on 30.09.2026.
//

import Foundation
import SwiftUI
import TaskForm

struct OnboardingView: View {
    let onboardingModel: OnboardingModel
    
    let text = TextStyle()
    let action: () -> Void
    
    var body: some View {
        GeometryReader { geometry in
            VStack {
                Spacer()
                
                Image(onboardingModel.image)
                
                VStack(alignment: .center, spacing: 12.0) {
                    text.h1(onboardingModel.title)
                        .foregroundStyle(Color("GreyNight"))
                    
                    text.s2(onboardingModel.description)
                        .foregroundStyle(Color("GreyDay"))
                        .multilineTextAlignment(.center)
                }
                
                Spacer()
                
                HStack {
                    if onboardingModel.lastScreen == false {
                        Spacer()
                        CustomButton(action: { action() }, buttonVariant: .primary, iconOnly: true, text: "Продолжить", width: 0)
                            .padding(.trailing, 32.0)
                    } else {
                        CustomButton(action: { action() }, buttonVariant: .primary, iconOnly: false, text: "Продолжить", width: geometry.size.width * 0.86)
                            .padding(.bottom, 4.0)
                    }
                }
            }
            .padding([.horizontal, .vertical], 16.0)
        }
    }
}

#Preview {
    let onboardingModel = OnboardingModel(image: "onboardingProgress",
        title: "Уровень за уровнем",
        description:
        """
        Выполняй задачи, зарабатывай опыт и 
        прокачивай свою продуктивность.                   
        """,
        lastScreen: false)
    OnboardingView(onboardingModel: onboardingModel, action: {  })
}
