// The Swift Programming Language
// https://docs.swift.org/swift-book
import SwiftUI

public extension View {
    func titleHiddenOnScroll(_ title: String, subtitle: String? = nil) -> some View {
        self.modifier(TitleHiddenOnScrollModifier(title: title, subtitle: subtitle))
    }
}

public struct TitleHiddenOnScrollModifier: ViewModifier {
    
    private enum HiddenState: Equatable {
        case hideTitleAndSub
        case hideSubtitle
        case none
    }
    
    private let scrollThreshold1 = 8.0
    private let scrollThreshold2 = 36.0
    @State private var isTitleVisible = true
    @State private var isSubtitleVisible = true
    
    public var title: String
    public var subtitle: String?
    
    public func body(content: Content) -> some View {
        VStack {
            content
        }
        .onScrollGeometryChange(for: HiddenState.self) { geometry in
            
            let contentInsetTop = geometry.contentInsets.top
            let contentOffsetY = geometry.contentOffset.y
            
            let scrollY = contentInsetTop + contentOffsetY
            
            if subtitle != nil {
                if scrollY > scrollThreshold2 {
                    return .hideTitleAndSub
                } else if scrollY > scrollThreshold1 {
                    return .hideSubtitle
                } else {
                    return .none
                }
            } else {
                if scrollY > scrollThreshold1 {
                    return .hideTitleAndSub
                } else {
                    return .none
                }
            }
        } action: { oldValue, newValue in
            switch newValue {
            case .hideTitleAndSub:
                isTitleVisible = false
                isSubtitleVisible = false
            case .hideSubtitle:
                isTitleVisible = true
                isSubtitleVisible = false
            case .none:
                isTitleVisible = true
                isSubtitleVisible = true
            }
        }
        .safeAreaInset(edge: .top) {
            MusicLargeTitle(
                title: title,
                isTitleVisible: isTitleVisible,
                subtitle: subtitle,
                isSubtitleVisible: isSubtitleVisible
            )
            .animation(.easeInOut(duration: 0.18), value: isTitleVisible)
            .animation(.easeInOut(duration: 0.18), value: isSubtitleVisible)
        }
    }
}

private struct MusicLargeTitle: View {
    let title: String
    let isTitleVisible: Bool
    let subtitle: String?
    let isSubtitleVisible: Bool
    
    let leadingPadding: CGFloat = 20
    let bottomPadding: CGFloat = 12

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.largeTitle)
                .bold()
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .opacity(isTitleVisible ? 1.0 : 0.0)

            if let subtitle, !subtitle.isEmpty {
                Text(subtitle)
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .opacity(isSubtitleVisible ? 1.0 : 0.0)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, leadingPadding)
        .padding(.bottom, bottomPadding)
        .padding(.top, 8) // ステータスバー分などは SafeAreaInset で調整も可
        .background(.clear)
    }
}
