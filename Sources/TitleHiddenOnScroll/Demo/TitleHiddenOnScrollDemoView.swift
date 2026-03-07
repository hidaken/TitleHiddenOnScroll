//
//  SwiftUIView.swift
//  HideTitleOnScroll
//
//  Created by hidaken on 2026/03/06.
//

import SwiftUI

private struct TitleHiddenOnScrollDemoView: View {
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

#Preview("TitleHiddenOnScrollDemoView") {
    TitleHiddenOnScrollDemoView()
}

private struct BasicExampleView: View {
    var body: some View {
        List(0..<100) { i in
            Text("Row \(i)")
        }
        .titleHiddenOnScroll("Items") // Hides the large title as you scroll
    }
}

#Preview("BasicExampleView") {
    BasicExampleView()
}

struct StackExampleView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(0..<50) { i in
                        Text("Line \(i)")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.vertical, 8)
                        Divider()
                    }
                }
                .padding(.horizontal)
            }
            .titleHiddenOnScroll("Overview", subtitle: "Subtitle")
        }
    }
}

#Preview("StackExampleView") {
    StackExampleView()
}
