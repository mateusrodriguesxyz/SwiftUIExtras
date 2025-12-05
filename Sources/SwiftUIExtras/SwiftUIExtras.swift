import SwiftUI
import PhotosUI

#Preview("Filter") {
    
    @Previewable @State var selection: Set<String> = ["one"]
    
    VStack {
        
        let options = ["one", "two", "three"]
        
        Filter(selection: $selection) {
            ForEach(options) { value in
                Text(value)
            }
        }
        
        Filter(selection: $selection) {
            ForEach(options) { value in
                Text(value)
            }
        }
        .buttonStyle(.bordered)
        
        Filter(selection: $selection) {
            ForEach(options) { value in
                Text(value)
            }
        }
        .buttonStyle(.borderedProminent)
        
        
        Filter(selection: $selection) {
            ForEach(options) { value in
                Text(value)
            }
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.capsule)
        .tint(.green)
        
    }
    .fixedSize()
    
}

#Preview("Group Single Selection") {
    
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

#Preview("Group Multi Selection") {
    
    @Previewable @State var selection: Set<Int> = [1]

    VStack {
        Group(selection: $selection) {
            ForEach([1, 2, 3, 4, 5]) { value in
                let color = selection.contains(value) ? Color.green : Color.yellow
                Text("\(value)")
                    .foregroundStyle(color)
                    .padding()
                    .background {
                        Circle()
                            .fill(color.quinary)
                    }
            }
        }
        .tint(.green)
    }
    
}

#Preview("Single Photo Selection") {
    
    @Previewable @State var selection: Image?
    
    VStack {
        PhotosPicker("Select Image", selection: Binding($selection))
        selection?
            .resizable()
            .scaledToFit()
            .frame(width: 300, height: 300)
        
    }
    
}

#Preview("Multi Photos Selection") {
    
    @Previewable @State var selection: [Image] = []
        
    VStack {
        PhotosPicker("Select Images", selection: Binding($selection))
        HStack {
            ForEach(selection.enumerated()) { (index, image) in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            }
        }
    }
    
}

#Preview("Checkmark") {
    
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

#Preview("Vertical Grid") {
    LazyVGrid(columns: 4) {
        ForEach([1, 2, 3, 4, 5, 6], id: \.self) { value in
            Color.red
                .aspectRatio(1, contentMode: .fill)
                .overlay {
                    Text("\(value)")
                }
        }
    }
    .padding(8)
}

#Preview("Horizontal Grid") {
    LazyHGrid(rows: 3) {
        ForEach([1, 2, 3, 4, 5, 6, 7, 8, 9, 10], id: \.self) { value in
            Color.red
                .aspectRatio(1, contentMode: .fill)
                .overlay {
                    Text("\(value)")
                }
        }
    }
    .frame(height: 200, alignment: .center)
}

#Preview("Flow Layout") {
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
        Group {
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
    }
    .padding()
}

#Preview("Pinterest Layout") {
    PinterestLayout {
        Color.red
            .frame(height: 100)
        Color.blue
            .frame(height: 200)
        Color.green
            .frame(height: 200)
        Color.yellow
            .frame(height: 50)
    }
    .padding()
}
