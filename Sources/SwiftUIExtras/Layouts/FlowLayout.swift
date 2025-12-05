import SwiftUI

#Preview {
    let names = [
        "Alice",
        "Bob",
        "Charlie",
        "David",
        "Eve",
        "Frank",
        "Grace",
        "Hannah",
        "Isaac",
        "Jack"
    ]
    FlowLayout {
        ForEach(names) { name in
            Text(name)
                .fontDesign(.rounded)
                .padding(.vertical, 4)
                .padding(.horizontal, 12)
                .overlay {
                    Capsule()
                        .stroke(.tertiary)
                }
        }
    }
    .padding()
}

public struct FlowLayout: Layout {
    
    let spacing: CGFloat
    
    public init(spacing: CGFloat? = nil) {
        self.spacing = spacing ?? 8
    }

    public func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {

        let containerWidth = proposal.width ?? .infinity
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        return layout(
            sizes: sizes,
            spacing: spacing,
            containerWidth: containerWidth
        ).size
    }

    public func placeSubviews(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) {
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        let offsets =
            layout(
                sizes: sizes,
                spacing: spacing,
                containerWidth: bounds.width
            ).offsets
        for (offset, subview) in zip(offsets, subviews) {
            subview.place(
                at: .init(
                    x: offset.x + bounds.minX,
                    y: offset.y + bounds.minY
                ),
                proposal: .unspecified
            )
        }
    }

    func layout(
        sizes: [CGSize],
        spacing: CGFloat = 8,
        containerWidth: CGFloat
    ) -> (offsets: [CGPoint], size: CGSize) {
        var result: [CGPoint] = []

        var currentPosition: CGPoint = .zero

        var lineHeight: CGFloat = 0

        var maxX: CGFloat = 0
        for size in sizes {
            if currentPosition.x + size.width > containerWidth {
                currentPosition.x = 0
                currentPosition.y += lineHeight + spacing
                lineHeight = 0
            }
            result.append(currentPosition)
            currentPosition.x += size.width

            maxX = max(maxX, currentPosition.x)
            currentPosition.x += spacing
            lineHeight = max(lineHeight, size.height)
        }
        let size =  CGSize(width: maxX, height: currentPosition.y + lineHeight)
        return (result, size)
    }

}
