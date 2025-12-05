import SwiftUI

enum Selection<SelectionValue: Hashable> {
    case single(Binding<SelectionValue>)
    case multi(Binding<Set<SelectionValue>>)
}

public struct _Picker<Content: View, SelectionValue: Hashable>: View {
    
    private let selection: Selection<SelectionValue>
    
    let content: Content
    
    //    init(selection: Selection<SelectionValue>, @ViewBuilder content: () -> Content) {
    //        self.selection = selection
    //        self.content = content()
    //    }
    
    @_disfavoredOverload
    init(selection: Binding<SelectionValue>, @ViewBuilder content: () -> Content) {
        self.selection = .single(selection)
        self.content = content()
    }
    
    init(selection: Binding<Set<SelectionValue>>, @ViewBuilder content: () -> Content) {
        self.selection = .multi(selection)
        self.content = content()
    }
    
    public var body: some View {
        _VariadicView.Tree(Root(selection: selection)) {
            content
        }
    }
    
    private struct Root: _VariadicView_MultiViewRoot {
            
        let selection: Selection<SelectionValue>

        @ViewBuilder
        func body(children: _VariadicView.Children) -> some View {
            ForEach(children) { child in
                let value = child.tag(as: SelectionValue.self)
                Button {
                    select(value)
                } label: {
                    child
                }
                .disabled(value == nil)
            }
        }
        
        private func select(_ value: SelectionValue?) {
            if let value {
                switch selection {
                    case .single(let binding):
                        binding.wrappedValue = value
                    case .multi(let binding):
                        if binding.wrappedValue.contains(value) {
                            binding.wrappedValue.remove(value)
                        } else {
                            binding.wrappedValue.insert(value)
                        }
                }
            }
        }
        
    }
    
}
