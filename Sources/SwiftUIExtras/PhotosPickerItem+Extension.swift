import PhotosUI
import SwiftUI

#Preview("Single Selection PhotosPicker") {
    
    @Previewable @State var selection: Image?
    
    VStack {
        PhotosPicker("Select Image", selection: Binding($selection))
        selection?
            .resizable()
            .scaledToFit()
            .frame(width: 300, height: 300)
        
    }
    
}

#Preview("Multi Selection PhotosPicker") {
    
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

extension Binding<PhotosPickerItem?> {
    public init(_ base: Binding<Image?>) {
        self.init {
            nil
        } set: { value in
            Task {
                base.wrappedValue = await value?.image
            }
        }
    }
}

extension Binding<[PhotosPickerItem]> {
    public init(_ base: Binding<[Image]>) {
        self.init {
            []
        } set: { value in
            Task {
                base.wrappedValue = await value.images
            }
        }
    }
}

extension PhotosPickerItem {
    public var image: Image? {
        get async {
            try? await self.loadTransferable(type: Data.self)
                .flatMap(UIImage.init(data:))
                .map(Image.init)
        }
    }
}

extension [PhotosPickerItem] {
    public var images: [Image] {
        get async {
            await withTaskGroup(of: Image?.self) { group in
                for item in self {
                    group.addTask {
                        try? await item.loadTransferable(type: Data.self)
                            .flatMap(UIImage.init(data:))
                            .map(Image.init)
                    }
                }
                var images = [Image]()
                for await result in group.compactMap({ $0 }) {
                    images.append(result)
                }
                return images
            }
        }
    }
}
