//
//  Localizables.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import Foundation

// Ideally should be replaces with localizable keys, codegen or anything else. Let's stick to the easiest solution for testing purposes
enum Localizables {
    enum Actions {
        static let `continue` = "Continue"
        static let takeQuiz = "Take a Quiz"
    }
    enum WelcomeScene {
        static let title = "Online Personal \nStyling.\nOutfits for\nEvery Woman."
    }
    enum PaywallScene {
        static let title = "First meeting with a stylist"
        static let subtitle = "Tessa caught my style with the first outfit she put together. Although we changed a few things she was great at finding what works for me!"
        static let subscriptionInfo = "Auto-renewable. Cancel anytime."
        static let hotDeal = "Hot deal 🔥 "
        static let forFree = "For free"
        static let oneTimePayment = "One time payment"
        
        static func tryDays(_ days: Int) -> String {
            return "Try \(days) days "
        }
        // $ sign should come from locale and we should take the corresponding price from the subscription. I won't mock that layer here so I'll kist stick to manually adding $
        static func priceDollars(_ sum: Double) -> String {
            return "$\(sum)"
        }
        static func thenSum(_ sum: Double, period: String) -> String {
            return "then \(priceDollars(sum)) \(billedPer(period))"
        }
        static func billedPer(_ period: String) -> String {
            return "billed \(period)"
        }
    }
}
