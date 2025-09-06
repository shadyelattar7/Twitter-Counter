//
//  TweetCounterView.swift
//  Presentation
//
//  Created by Al-attar on 03/09/2025.
//

import SwiftUI


struct TweetCounterView: View {
    @StateObject var viewModel: TweetCounterViewModel
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    LogoView()
                        .padding(.top, 8)
                    
                    HStack(spacing: 16) {
                        InfoBoxView(
                            title: "Characters Typed",
                            value: viewModel.typedCountText
                        )
                        InfoBoxView(
                            title: "Characters Remaining",
                            value: "\(viewModel.remainingCount)"
                        )
                    }
                    
                    TweetTextEditorView(text: $viewModel.tweetText)
                    
                    HStack {
                        Button("Copy Text") {
                            UIPasteboard.general.string = viewModel.tweetText
                        }
                        .font(.system(size: TweetCounterConstants.actionFontSize, weight: .medium))
                        .foregroundColor(.white)
                        .frame(width: TweetCounterConstants.buttonWidth, height: TweetCounterConstants.buttonHeight)
                        .background(Color.copyButtonGreen)
                        .cornerRadius(TweetCounterConstants.buttonCornerRadius)
                        
                        Spacer()
                        
                        Button("Clear Text") {
                            viewModel.tweetText = ""
                        }
                        .font(.system(size: TweetCounterConstants.actionFontSize, weight: .medium))
                        .foregroundColor(.white)
                        .frame(width: TweetCounterConstants.buttonWidth, height: TweetCounterConstants.buttonHeight)
                        .background(Color.clearButtonRed)
                        .cornerRadius(TweetCounterConstants.buttonCornerRadius)
                        
                    }
                    .padding(.horizontal, TweetCounterConstants.horizontalPadding)
                    .padding(.bottom, TweetCounterConstants.buttonsBottomSpacing)
                    
                    PostTweetButtonView {
                        viewModel.postTweetMock()
                    }
                    .disabled(viewModel.isPostButtonDisabled)
                    .opacity(viewModel.isPostButtonDisabled ? 0.5 : 1.0)
                    
                    if viewModel.isPosting {
                        ProgressView("Posting...")
                    }
                }
                .padding()
                .onReceive(
                    viewModel.$tweetText
                ) { text in
                    viewModel.updateTweet(text)
                }
                .scrollDismissesKeyboard(.interactively)
                .alert(isPresented: $viewModel.showSuccess) {
                    Alert(
                        title: Text("✅ Success"),
                        message: Text("Your tweet was posted!"),
                        dismissButton: .default(Text("OK"))
                    )
                    
                }
                .navigationTitle("Twitter character count")
                .navigationBarTitleDisplayMode(.inline)
            }
        }
    }
}
