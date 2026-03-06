//
//  SwiftUIView.swift
//  HideTitleOnScroll
//
//  Created by hidaken on 2026/03/06.
//

import SwiftUI

struct TitleHiddenOnScrollDemoView: View {
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                ScrollView {
                    ForEach(1...50, id: \.self) { number in
                        NavigationLink("Line \(number)") {
                            Text("No.\(number) Page")
                        }
                        .font(.title)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                    }
                }
            }
            .titleHiddenOnScroll("Home 2")
        }
    }
}

#Preview {
    TitleHiddenOnScrollDemoView()
}
