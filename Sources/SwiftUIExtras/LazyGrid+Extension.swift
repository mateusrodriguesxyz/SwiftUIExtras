import SwiftUI

extension LazyVGrid {
    
    public init(
        columns: Int,
        alignment: HorizontalAlignment = .center,
        spacing: CGFloat? = nil,
        pinnedViews: PinnedScrollableViews = .init(),
        @ViewBuilder content: () -> Content
    ) {
        self.init(
            columns: Array(repeating: GridItem(.flexible()), count: columns),
            alignment: alignment,
            spacing: spacing,
            pinnedViews: pinnedViews,
            content: content)
    }
    
}

extension LazyHGrid {
    
    public init(
        rows: Int,
        alignment: VerticalAlignment = .center,
        spacing: CGFloat? = nil,
        pinnedViews: PinnedScrollableViews = .init(),
        @ViewBuilder content: () -> Content
    ) {
        self.init(
            rows: Array(repeating: GridItem(.flexible()), count: rows),
            alignment: alignment,
            spacing: spacing,
            pinnedViews: pinnedViews,
            content: content)
    }
    
}

#Preview {
    LazyVGrid(columns: 4) {
        ForEach([1, 2, 3, 4, 5, 6]) { value in
            Color.red
                .aspectRatio(1, contentMode: .fill)
                .overlay {
                    Text("\(value)")
                }
        }
    }
    .padding(8)
}

#Preview {
    LazyHGrid(rows: 3) {
        ForEach([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]) { value in
            Color.red
                .aspectRatio(1, contentMode: .fill)
                .overlay {
                    Text("\(value)")
                }
        }
    }
    .frame(height: 200, alignment: .center)
}
