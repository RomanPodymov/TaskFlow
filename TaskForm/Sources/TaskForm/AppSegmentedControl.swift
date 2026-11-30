//
//  App.swift
//  TaskFlow
//
//  Created by mac on 04.11.2026.
//

import SwiftUI


public struct SegmentModel: Hashable {
    public init(value: String) {
        self.value = value
    }

    public let value: String
}

struct SegmentView: View {
    let text = TextStyle()
    let segmentModel: SegmentModel
    @Binding var controlData: SegmentModel
    var textColor: String {
        if segmentModel == controlData {
            return "PrimaryDay"
        }
        
        return "GreyNight"
    }
    
    var body: some View {
        
        ZStack {
            if controlData == segmentModel {
                RoundedRectangle(cornerRadius: 8.0)
                    .stroke()
                    .foregroundStyle(Color("PrimaryDay", bundle: .module))
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 8.0)
                            .foregroundStyle(Color("GreyShine", bundle: .module))
                    )
            }
            
            text.s2(segmentModel.value)
                .foregroundStyle(Color(textColor, bundle: .module))
                .frame(height: 44.0)
                .frame(maxWidth: .infinity)
            }
        .onTapGesture {
            controlData = segmentModel
            print(controlData)
        }
    }
}

public struct SegmentedControlView: View {
    @Binding var controlData: SegmentModel
    let segmentsData: [SegmentModel]
    let width: CGFloat
    
    public init(controlData: Binding<SegmentModel>, segmentsData: [SegmentModel], width: CGFloat) {
        self._controlData = controlData
        self.segmentsData = segmentsData
        self.width = width
    }

    public var body: some View {
        ZStack {
                RoundedRectangle(cornerRadius: 8.0)
                    .stroke()
                    .foregroundStyle(Color("GreyMorning", bundle: .module))
                
                HStack(spacing: 0) {
                    ForEach(segmentsData, id: \.self) { segment in
                        SegmentView(segmentModel: segment, controlData: $controlData)
                    }
                }
            }
            .frame(width: width, height: 44.0)
        }
    }

//#Preview {
//    SegmentedControlView(controlData: $controlData),
//    segmentsData: [
//        SegmentModel(value: "за 5 минут"),
//        SegmentModel(value: "за 10 минут"),
//        SegmentModel(value: "за 15 минут")
//    ], width: 375.0)
//}
