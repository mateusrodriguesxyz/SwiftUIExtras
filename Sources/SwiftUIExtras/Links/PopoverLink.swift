import SwiftUI

#Preview {
    PopoverLink {
        Text("Content")
            .frame(width: 200, height: 50)
    } label: {
        Text("PopoverLink")
    }
}

public struct PopoverLink<Content, Label>: View where Content: View, Label: View {

    let label: Label

    @State private var isPresented = false

    @ViewBuilder var content: Content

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
        .popover(isPresented: $isPresented) {
            content
                .presentationCompactAdaptation(.popover)
        }
    }

}
