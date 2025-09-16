//
//  Text+Extensions.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import SwiftUI

extension Text {
    static let legalAgreementUrls = Text("By tapping Get started or I already have an account, you agree to our \(Text(.init("[Terms of Use](https://example.com)")).underline()) and \(Text(.init("[Privacy Policy](https://example.com)").underline())).")
    static let termsOfUseUrl = Text(.init("[Terms of Use](https://example.com)").underline())
    static let privacyPolicyUrl = Text(.init("[Privacy Policy](https://example.com)").underline())
}
