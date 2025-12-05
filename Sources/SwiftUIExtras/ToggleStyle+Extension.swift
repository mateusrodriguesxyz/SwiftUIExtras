import SwiftUI

#Preview {
    
    @Previewable @State var isOn = false
    
    List {
        Toggle(isOn: $isOn) {
            Text("Square (Default)")
        }
        .toggleStyle(.checkmark)
                
        Toggle(isOn: $isOn) {
            Text("Square Fill")
        }
        .toggleStyle(.checkmark)
        .symbolVariant(.fill)
        
        Toggle(isOn: $isOn) {
            Text("Circle")
        }
        .toggleStyle(.checkmark)
        .symbolVariant(.circle)
        
        Toggle(isOn: $isOn) {
            Text("Circle Fill")
        }
        .toggleStyle(.checkmark)
        .symbolVariant(.circle.fill)
        
        Toggle(isOn: $isOn) {
            Text("Symbol")
        }
        .toggleStyle(.symbol("heart"))
        
        Toggle(isOn: $isOn) {
            Text("Symbol On/Off")
        }
        .toggleStyle(.symbol("speaker.fill", "speaker.slash.fill"))
    }
}

public struct CheckmarkToggleStyle: ToggleStyle {
        
    @Environment(\.symbolVariants) var symbolVariants
    
    public func makeBody(configuration: Configuration) -> some View {
        LabeledContent {
            Button {
                configuration.isOn.toggle()
            } label: {
                let shape = symbolVariants.contains(.circle) ? "circle" : "square"
                let fill = symbolVariants.contains(.fill) ? ".fill" : ""
                Image(systemName: configuration.isOn ? "checkmark.\(shape)\(fill)" : shape)
                    .environment(\.symbolVariants, .none)
            }
        } label: {
            configuration.label
        }
        .buttonStyle(.borderless)
    }
}

public struct SymbolToggleStyle: ToggleStyle {
        
    @Environment(\.symbolVariants) var symbolVariants
    
    let on: String
    let off: String
    
    public func makeBody(configuration: Configuration) -> some View {
        LabeledContent {
            Button {
                configuration.isOn.toggle()
            } label: {
                Image(systemName: configuration.isOn ? on : off)
            }
        } label: {
            configuration.label
        }
        .buttonStyle(.borderless)
    }
}

extension ToggleStyle where Self == CheckmarkToggleStyle {
    public static var checkmark: CheckmarkToggleStyle { .init() }
}

extension ToggleStyle where Self == SymbolToggleStyle {
    public static func symbol(_ on: String, _ off: String) -> SymbolToggleStyle {
        .init(on: on, off: off)
    }
    public static func symbol(_ symbol: String) -> SymbolToggleStyle {
        .init(on: "\(symbol).fill", off: symbol)
    }
}
