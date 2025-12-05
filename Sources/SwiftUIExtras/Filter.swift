//
//  Filter.swift
//  UIKitSandbox
//
//  Created by Mateus Rodrigues on 21/09/24.
//

import SwiftUI

#Preview {
    
    @Previewable @State var selection: Set<String> = ["aaa"]
    
    VStack {
        
        Filter(selection: $selection) {
            ForEach(["aaa", "bbb", "ccc"]) { value in
                Text(value)
            }
        }
        
        Filter(selection: $selection) {
            ForEach(["aaa", "bbb", "ccc"]) { value in
                Text(value)
            }
        }
        .buttonStyle(.bordered)
        
        Filter(selection: $selection) {
            ForEach(["aaa", "bbb", "ccc"]) { value in
                Text(value)
            }
        }
        .buttonStyle(.borderedProminent)
        
        
        Filter(selection: $selection) {
            ForEach(["aaa", "bbb", "ccc"]) { value in
                Text(value)
            }
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.circle)
        .tint(.green)
        
    }
    .padding()
    .fixedSize()
    
}

public struct Filter<Content: View, SelectionValue: Hashable>: View {
        
    private let selection: Selection<SelectionValue>
    
    private let content: Content
    
    @_disfavoredOverload
    public init(selection: Binding<SelectionValue>, @ViewBuilder content: () -> Content) {
        self.selection = .single(selection)
        self.content = content()
    }
 
    public init(selection: Binding<Set<SelectionValue>>, @ViewBuilder content: () -> Content) {
        self.selection = .multi(selection)
        self.content = content()
    }
    
    public var body: some View {
        ScrollView(.horizontal) {
            HStack {
                _VariadicView.Tree(_FilterLayout(selection: selection)) {
                    content
                }
            }
        }
        .scrollIndicators(.hidden)
        .scrollClipDisabled()
    }
}

fileprivate struct _FilterLayout<SelectionValue: Hashable>: _VariadicView_MultiViewRoot {
        
    let selection: Selection<SelectionValue>

    @ViewBuilder
    func body(children: _VariadicView.Children) -> some View {
        ForEach(children) { child in
            let tag = child.tag(as: SelectionValue.self)
            let isOn: Binding<Bool> = .init(
                get: { isSelected(tag) },
                set: { _ in action(tag) }
            )
            Toggle(isOn: isOn) {
                child
            }
            .toggleStyle(.button)

        }
    }
    
    private func isSelected(_ tag: SelectionValue?) -> Bool {
        switch selection {
            case .single(let binding):
                return binding.wrappedValue == tag
            case .multi(let binding):
                if let tag {
                    return binding.wrappedValue.contains(tag)
                } else {
                    return false
                }
        }
    }
    
    private func action(_ tag: SelectionValue?) {
        if let tag {
            switch selection {
                case .single(let binding):
                    binding.wrappedValue = tag
                case .multi(let binding):
                    if binding.wrappedValue.contains(tag) {
                        binding.wrappedValue.remove(tag)
                    } else {
                        binding.wrappedValue.insert(tag)
                    }
            }
        }
    }
    
}
