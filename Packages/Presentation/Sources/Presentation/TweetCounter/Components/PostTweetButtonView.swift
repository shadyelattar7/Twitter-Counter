//
//  PostTweetButtonView.swift
//  Presentation
//
//  Created by Al-attar on 05/09/2025.
//

import SwiftUI

// MARK: - Post Tweet Button
struct PostTweetButtonView: View {
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text("Post tweet")
                .font(.system(size: TweetCounterConstants.postButtonFontSize, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, minHeight: TweetCounterConstants.postButtonHeight)
                .padding(.horizontal, TweetCounterConstants.horizontalPadding)
                .background(Color.postButtonBlue)
                .cornerRadius(TweetCounterConstants.postButtonCornerRadius)
        }
    }
}
