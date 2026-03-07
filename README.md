# TitleHiddenOnScroll

A lightweight utility for SwiftUI that hides and reveals the navigation bar title based on scroll position. This package targets Swift 6.2 and iOS 18+.

> Note: This README follows the style of the provided CustomTabView example. Code snippets below are reference implementations and may evolve with the package.

## Features
- Smoothly hide/show a navigation title as the user scrolls
- Simple SwiftUI-first API (with room to support UIKit if needed)
- No external dependencies, lightweight

## Requirements
- iOS 18.0+
- Swift 6.2+
- SwiftUI

## Installation
Add via Swift Package Manager.

1. In Xcode, choose "Add Package Dependencies" and enter this repository URL
2. Add `TitleHiddenOnScroll` to your target

If you prefer to edit Package.swift directly, use:

```swift
.dependencies([
    .package(url: "https://github.com/your-account/TitleHiddenOnScroll.git", from: "1.0.0")
])

.targets([
    .target(
        name: "YourApp",
        dependencies: [
            .product(name: "TitleHiddenOnScroll", package: "TitleHiddenOnScroll")
        ]
    )
])
```

## Usage

Below are reference implementations for common setups. API names may evolve; check source for the latest.

### Basic SwiftUI (List)
Apply the modifier to a scrollable view and set a navigation title.

```swift
import SwiftUI
import TitleHiddenOnScroll

struct BasicExampleView: View {
    var body: some View {
        List(0..<100) { i in
            Text("Row \(i)")
        }
        .titleHiddenOnScroll("Items") // Hides the large title as you scroll
    }
}
```

### With Subtitle (in NavigationStack)

Works with subtitle in Navigation​Stack.

```swift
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
```
