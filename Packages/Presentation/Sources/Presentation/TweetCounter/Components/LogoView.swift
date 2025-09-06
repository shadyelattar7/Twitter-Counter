//
//  LogoView.swift
//  Presentation
//
//  Created by Al-attar on 05/09/2025.
//

import SwiftUI

// MARK: - Logo View
struct LogoView: View {
    var body: some View {
        Image("Twitter logo", bundle: .main)
            .resizable()
            .scaledToFit()
            .frame(width: TweetCounterConstants.logoSize, height: TweetCounterConstants.logoSize)
    }
}
