import SwiftUI

#Preview {
    FullScreenCoverLink {
        Text("Content")
    } label: {
        Label("FullScreenCoverLink", systemImage: "star")
    }
}

public struct FullScreenCoverLink<Content: View, Label: View>: View {
    
    let content: Content
    let label: Label
    
    @State private var isPresented = false
    
    public init(@ViewBuilder content: () -> Content, @ViewBuilder label: () -> Label) {
        self.content = content()
        self.label = label()
    }

    public init(title: String, systemImage: String, @ViewBuilder content: () -> Content) where Label == SwiftUI.Label<Text, Image> {
        self.content = content()
        self.label = Label(title, systemImage: systemImage)
    }
        
    public var body: some View {
        Button {
            isPresented = true
        } label: {
            label
        }
        .fullScreenCover(isPresented: $isPresented) {
            content
        }
    }

}

extension FullScreenCoverLink where Label == Text {
    
    public init(
        _ titleKey: LocalizedStringKey,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.init(content: content) {
            Text(titleKey)
        }
    }
    
}
