import SwiftUI

#Preview("Single Selection") {
    
    @Previewable @State var selection: Int = 1
    
    HStack {
        Group(selection: $selection) {
            Image(systemName: "1.circle")
                .symbolVariant(selection == 1 ? .fill : .none)
                .tag(1)
            Image(systemName: "2.circle")
                .symbolVariant(selection == 2 ? .fill : .none)
                .tag(2)
            Image(systemName: "3.circle")
                .symbolVariant(selection == 3 ? .fill : .none)
                .tag(3)
        }
        .font(.title)
        .fontWeight(.light)
    }
    
}

#Preview("Multi Selection") {
    
    @Previewable @State var selection: Set<Int> = [1]

    VStack {
        Group(selection: $selection) {
            ForEach([1, 2, 3, 4, 5]) { value in
                Text("\(value)")
                    .foregroundStyle(selection.contains(value) ? Color.green : Color.yellow)
                    .padding()
                    .background(
                        selection.contains(value) ? AnyShapeStyle(.tint.quinary) : AnyShapeStyle(Color.yellow.quinary),
                        in: .circle
                    )
            }
        }
        .tint(.green)
    }
    
}

extension Group {
    
    @_disfavoredOverload
    @MainActor
    public init<SelectionValue: Hashable, SelectableContent: View>(
        selection: Binding<SelectionValue>,
        @ViewBuilder content: () -> SelectableContent
    ) where Content == _Picker<SelectableContent, SelectionValue> {
        self.init {
            _Picker(selection: selection, content: content)
        }
    }
    
    @MainActor
    public init<SelectionValue: Hashable, SelectableContent: View>(
        selection: Binding<Set<SelectionValue>>,
        @ViewBuilder content: () -> SelectableContent
    ) where Content == _Picker<SelectableContent, SelectionValue> {
        self.init {
            _Picker(selection: selection, content: content)
        }
    }
    
}
