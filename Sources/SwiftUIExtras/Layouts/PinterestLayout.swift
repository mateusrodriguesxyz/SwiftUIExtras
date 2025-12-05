import SwiftUI

public struct PinterestLayout: Layout {
    
    private let columns: Int
    private let spacing: CGFloat
    
    public init(columns: Int = 2, spacing: CGFloat = 8) {
        self.columns = columns
        self.spacing = spacing
    }
    
    public func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let safeProposalWidth = proposal.replacingUnspecifiedDimensions().width
        let cardWidth = (safeProposalWidth - spacing) / CGFloat(columns)
        var columnHeights = [CGFloat](repeating: 0.0, count: columns)
        
        for subView in subviews {
            let height = subView.sizeThatFits(.init(width: cardWidth, height: nil)).height
            let columnIndex = columnHeights.enumerated().min(by: { $0.element < $1.element })!.offset
           
            if columnHeights[columnIndex] > 0 {
                columnHeights[columnIndex] += spacing
            }

            columnHeights[columnIndex] += height
        }

        return CGSize(
            width: cardWidth * CGFloat(columns) + spacing,
            height: columnHeights.max() ?? .zero
        )
    }
    
    public func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let safeProposalWidth = proposal.replacingUnspecifiedDimensions().width
        let cardWidth = (safeProposalWidth - spacing) / CGFloat(columns)
        var yOffset = [CGFloat](repeating: bounds.minY, count: columns)
        
        for subView in subviews {
            let columnIndex = yOffset.enumerated().min(by: { $0.element < $1.element })!.offset
            let x = bounds.minX + (cardWidth + spacing) * CGFloat(columnIndex)
            
            let height = subView.sizeThatFits(.init(width: cardWidth, height: nil)).height
            let y = yOffset[columnIndex]
            
            subView.place(
                at: CGPoint(x: x, y: y),
                proposal: ProposedViewSize(width: cardWidth, height: height)
            )
            
            yOffset[columnIndex] += height + spacing
        }
    }
}
