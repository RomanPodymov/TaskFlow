//
//  Text.swift
//  TaskFlow
//
//  Created by mac on 01.10.2026.
//

import CoreText
import SwiftUI

public struct TextStyle {
    private static let registerFonts: Void = {
        for name in ["Commissioner-Bold", "Onest-Medium", "Onest-Regular"] {
            if let url = Bundle.module.url(forResource: name, withExtension: "ttf") {
                CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
            }
        }
    }()

    public init() {
        _ = Self.registerFonts
    }

    public func h1(_ text: String) -> some View {
        let fontSize: CGFloat = 24.0
        let lineHeight: CGFloat = 28.0
        
        return Text(text)
            .font(Font.custom("Commissioner-Bold", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    public func h2(_ text: String) -> some View {
        let fontSize: CGFloat = 18.0
        let lineHeight: CGFloat = 22.0
        
        return Text(text)
            .font(Font.custom("Commissioner-Bold", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    public func h3(_ text: String) -> some View {
        let fontSize: CGFloat = 16.0
        let lineHeight: CGFloat = 20.0
        
        return Text(text)
            .font(Font.custom("Commissioner-Bold", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    public func h4(_ text: String) -> some View {
        let fontSize: CGFloat = 14.0
        let lineHeight: CGFloat = 16.0
        
        return Text(text)
            .font(Font.custom("Commissioner-Bold", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    public func h5(_ text: String) -> some View {
        let fontSize: CGFloat = 12.0
        let lineHeight: CGFloat = 14.0
        
        return Text(text)
            .font(Font.custom("Commissioner-Bold", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    public func s1(_ text: String) -> some View {
        let fontSize: CGFloat = 16.0
        let lineHeight: CGFloat = 20.0

        
        return Text(text)
            .font(Font.custom("Onest-Medium", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    public func s2(_ text: String) -> some View {
        let fontSize: CGFloat = 14.0
        let lineHeight: CGFloat = 18.0
        
        return Text(text)
            .font(Font.custom("Onest-Medium", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    public func s3(_ text: String) -> some View {
        let fontSize: CGFloat = 12.0
        let lineHeight: CGFloat = 14.0
        
        return Text(text)
            .font(Font.custom("Onest-Medium", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    public func p1(_ text: String) -> some View {
        let fontSize: CGFloat = 14.0
        let lineHeight: CGFloat = 22.0
        
        return Text(text)
            .font(Font.custom("Onest-Regular", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
    
    public func p2(_ text: String) -> some View {
        let fontSize: CGFloat = 12.0
        let lineHeight: CGFloat = 16.0
        
        return Text(text)
            .font(Font.custom("Onest-Regular", size: fontSize))
            .lineSpacing(fontSize - lineHeight)
    }
}
