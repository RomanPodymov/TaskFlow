//
//  AddDateView.swift
//  TaskFlow
//
//  Created by mac on 18.11.2026.
//

import SwiftUI

struct AddDateView: View {
    let text = TextStyle()
    let components = Calendar.current.dateComponents([.year, .month, .day, .weekday], from: .now)
    
    @State var date: Date = .now
    
    var body: some View {
        HStack(spacing: 6.0) {
            Image("CalendarDay", bundle: .module)
                .resizable()
                .frame(width: 18.0, height: 18.0)
                .scaledToFit()
                .foregroundStyle(Color("GreyNight", bundle: .module))
                
                
            text.s2("Дата")
                
            Spacer()
                
            CalendarInputView(width: 196.0, date: $date)
            
            }
        }
    }

struct CalendarInputView: View {
    let text = TextStyle()
    let width: CGFloat
    
    let dateViewModel = DateViewModel()
    
    @State var isOn: Bool = false
    @Binding var date: Date
    let calendar: Calendar = .current
    
    var body: some View {
        HStack {
            text.p1(dateViewModel.evaluateDate(
                date: date,
                isFull: true
            )
        )
            
            Spacer()
            
            Image("arrowDown", bundle: .module)
                .resizable()
                .frame(width: 14.0, height: 14.0)
                .foregroundStyle(Color("PrimaryDay", bundle: .module))
                .frame(width: 24.0, height: 24.0)
                .rotationEffect(.degrees(isOn ? 180.0 : 0))
                .animation(.spring, value: isOn)
                .background(
                    RoundedRectangle(cornerRadius: 4.0)
                        .foregroundStyle(isOn ? Color("PrimaryDayEarly", bundle: .module) : Color("PrimaryMorning", bundle: .module))
                )
        }
        .padding(.horizontal, 8.0)
        .frame(width: width, height: 40.0)
        .background(
            RoundedRectangle(cornerRadius: 8.0)
                .stroke()
                .foregroundStyle(isOn ? Color("PrimaryDay", bundle: .module) : Color("GreyMorning", bundle: .module))
        )
        .onTapGesture {
            isOn.toggle()
        }
        
        .overlay(alignment: .topTrailing) {
            if isOn {
                CalendarView(date: $date)
                    .offset(y: 48.0)
            }
        }
    }
}

struct CalendarView: View {
    let text = TextStyle()
    let daysOfWeek: [String] = ["Пн", "Вт", "Ср", "Чт", "Пт", "Сб", "Вс"]
    let dateViewModel = DateViewModel()
    
    @Binding var date: Date
    
    var body: some View {
        VStack(spacing: 12.0) {
            HStack {
                Button("Left") {
                    chevronButtonAction(adding: false)
                }
                .buttonStyle(calendarChevronButton(image: "chevronLeft"))
                
                Spacer()
                
                text.h4(dateViewModel.evaluateDate(
                    date: date,
                    isFull: false
                )
            )
                
                Spacer()
                
                Button("Right") {
                    chevronButtonAction(adding: true)
                }
                .buttonStyle(calendarChevronButton(image: "chevronRight"))
            }
            
            VStack(spacing: 0) {
                HStack {
                    ForEach(daysOfWeek, id: \.self) { day in
                        text.p2(day)
                            .foregroundStyle(Color("GreyDay", bundle: .module))
                            .frame(maxWidth: .infinity)
                    }
                }
            }
            
            Spacer()
        }
        .frame(width: 296.0, height: 320.0)
        .padding(8.0)
        .overlay(
            RoundedRectangle(cornerRadius: 8.0)
                .stroke()
                .foregroundStyle(Color("GreyMorning", bundle: .module))
        )
        .background(Color("GreyShine", bundle: .module))
    }
    
    private func chevronButtonAction(adding: Bool) {
        date = Calendar.current.date(
            byAdding: .month,
            value: adding ? 1 : -1,
            to: date
        ) ?? .now
    }
}

struct calendarChevronButton: ButtonStyle {
    let image: String?
    
    func makeBody(configuration: Configuration) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 4.0)
                .foregroundStyle(configuration.isPressed ? Color("PrimaryDayEarly", bundle: .module) : Color("PrimaryMorning", bundle: .module))
            
            Image(image ?? "placeholder", bundle: .module)
                .resizable()
                .foregroundStyle(Color("PrimaryDay", bundle: .module))
                .frame(width: 16.0, height: 16.0)
                .scaledToFit()
        }
        .frame(width: 32.0, height: 32.0)
        .scaleEffect(configuration.isPressed ? 0.82 : 1.0)
        .animation(.spring, value: configuration.isPressed)
    }
}

struct DateViewModel {
    func evaluateDate(date: Date, isFull: Bool) -> String {
        let calendar: Calendar = .current
        var fullLength: String = ""
        var shortLength: String = ""
        
        let day = calendar.component(.day, from: date)
        let month = calendar.component(.month, from: date)
        let year = calendar.component(.year, from: date)
        
        if isFull {
            switch month {
            case 1:
                fullLength = "\(day) января \(year)"
            case 2:
                fullLength = "\(day) февраля \(year)"
            case 3:
                fullLength = "\(day) марта \(year)"
            case 4:
                fullLength = "\(day) апреля \(year)"
            case 5:
                fullLength = "\(day) мая \(year)"
            case 6:
                fullLength = "\(day) июня \(year)"
            case 7:
                fullLength = "\(day) июля \(year)"
            case 8:
                fullLength = "\(day) августа \(year)"
            case 9:
                fullLength = "\(day) сентября \(year)"
            case 10:
                fullLength = "\(day) октября \(year)"
            case 11:
                fullLength = "\(day) ноября \(year)"
            default:
                fullLength = "\(day) декабря \(year)"
            }
            
            return fullLength
        } else {
            switch month {
            case 1:
                shortLength = "Январь \(year)"
            case 2:
                shortLength = "Февраль \(year)"
            case 3:
                shortLength = "Март \(year)"
            case 4:
                shortLength = "Апрель \(year)"
            case 5:
                shortLength = "Май \(year)"
            case 6:
                shortLength = "Июнь \(year)"
            case 7:
                shortLength = "Июль \(year)"
            case 8:
                shortLength = "Август \(year)"
            case 9:
                shortLength = "Сентябрь \(year)"
            case 10:
                shortLength = "Октябрь \(year)"
            case 11:
                shortLength = "Ноябрь \(year)"
            default:
                shortLength = "Декабрь \(year)"
            }
            
            return shortLength
        }
    }
    
}


#Preview {
    AddDateView()
}
