//
//  CustomButtonStyles.swift
//  TaskFlow
//
//  Created by mac on 20.10.2026.
//

import SwiftUI

struct ExampleView: View {
    var body: some View {
        Button("Tap me") {
            print("Button Tapped")
        }
        .buttonStyle(AppButton(
            appearance: .standard,
            variant: .secondary,
            iconOnly: true,
            width: nil,
            image: "chevronRight"))
        .disabled(false)
    }
}

public struct AppButton: ButtonStyle {
    public enum ButtonAppearance {
        case standard
        case destructive
    }
    
    let appearance: ButtonAppearance
    
    public enum ButtonVariant {
        case primary
        case secondary
    }
    
    let variant: ButtonVariant
    let iconOnly: Bool
    let width: CGFloat?
    
    @Environment(\.isEnabled) var isEnabled
    let image: String?
    
    public init(appearance: ButtonAppearance, variant: ButtonVariant, iconOnly: Bool, width: CGFloat?, image: String?) {
        self.appearance = appearance
        self.variant = variant
        self.iconOnly = iconOnly
        self.width = width
        self.image = image
    }

    public func makeBody(configuration: Configuration) -> some View {
        switch iconOnly {
        case false:
            configuration.label
                .font(Font.custom("Commissioner-Bold", size: 14.0))
                .foregroundStyle(defineFGColor(
                    appearance: appearance,
                    variant: variant,
                    isPressed: configuration.isPressed,
                    isEnabled: isEnabled))
                .frame(height: 56.0)
                .frame(maxWidth: width)
                .padding(.horizontal, 56.0)
                .background(
                    RoundedRectangle(cornerRadius: 12.0)
                        .foregroundStyle(defineBGColor(
                            appearance: appearance,
                            variant: variant,
                            isPressed: configuration.isPressed,
                            isEnabled: isEnabled))
                )
                .scaleEffect(configuration.isPressed ? 0.82 : 1.0)
                .animation(.spring, value: configuration.isPressed)
        case true:
            Image(image ?? "placeholder", bundle: .module)
                .resizable()
                .foregroundStyle(defineFGColor(
                    appearance: appearance,
                    variant: variant,
                    isPressed: configuration.isPressed,
                    isEnabled: isEnabled))
                .frame(width: 20, height: 20)
                .scaledToFit()
                .frame(width: 56.0, height: 56.0)
                .background(
                    RoundedRectangle(cornerRadius: 12.0)
                        .foregroundStyle(defineBGColor(
                            appearance: appearance,
                            variant: variant,
                            isPressed: configuration.isPressed,
                            isEnabled: isEnabled))
                )
                .scaleEffect(configuration.isPressed ? 0.82 : 1.0)
                .animation(.spring, value: configuration.isPressed)
                
        }
    }
    
    private func defineBGColor(
        appearance: ButtonAppearance,
        variant: ButtonVariant,
        isPressed: Bool,
        isEnabled: Bool)
    -> Color {
        switch (appearance, variant, isEnabled) {
        case (.standard, .primary, true):
            return isPressed ? Color("PrimaryDayLate", bundle: .module) : Color("PrimaryDay", bundle: .module)
        case (.standard, .primary, false):
            return Color("GreyMorningEarly", bundle: .module)
        case (.destructive, .primary, true):
            return isPressed ? Color("RedEvening", bundle: .module) : Color("RedDay", bundle: .module)
        case (.destructive, .primary, false):
            return Color("GreyMorningEarly", bundle: .module)
        case (.standard, .secondary, true):
            return isPressed ? Color("PrimaryDayEarly", bundle: .module) : Color("PrimaryMorning", bundle: .module)
        case (.standard, .secondary, false):
            return Color("GreyMorningEarly", bundle: .module)
        case (.destructive, .secondary, true):
            return isPressed ? Color("RedMorning", bundle: .module) : Color("RedMorningEarly", bundle: .module)
        case (.destructive, .secondary, false):
            return Color("GreyMorningEarly", bundle: .module)
        }
    }
    
    private func defineFGColor(
        appearance: ButtonAppearance,
        variant: ButtonVariant,
        isPressed: Bool,
        isEnabled: Bool)
    -> Color {
        switch (appearance, variant, isEnabled) {
        case (.standard, .primary, true):
            return Color("GreyShine", bundle: .module)
        case (.standard, .primary, false):
            return Color("GreyShine", bundle: .module)
        case (.destructive, .primary, true):
            return Color("GreyShine", bundle: .module)
        case (.destructive, .primary, false):
            return Color("GreyShine", bundle: .module)
        case (.standard, .secondary, true):
            return Color("PrimaryDay", bundle: .module)
        case (.standard, .secondary, false):
            return Color("GreyShine", bundle: .module)
        case (.destructive, .secondary, true):
            return Color("RedDay", bundle: .module)
        case (.destructive, .secondary, false):
            return Color("GreyShine", bundle: .module)
        }
    }
}

#Preview {
    ExampleView()
}
