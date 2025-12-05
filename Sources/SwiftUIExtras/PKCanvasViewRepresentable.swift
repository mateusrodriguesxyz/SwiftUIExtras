//
//  PKCanvasViewRepresentable.swift
//  SwiftUIExtras
//
//  Created by Mateus Rodrigues on 11/11/25.
//

import SwiftUI
import PencilKit

public struct PKCanvasViewRepresentable: UIViewRepresentable {
    
    public typealias Coordinator = PKCanvasViewRepresentableCoordinator
    
    @Binding var drawing: PKDrawing
        
    var onDidBegin: () -> Void = { }
    var onDidEnd: () -> Void  = { }
    
    public init(drawing: Binding<PKDrawing>, onDidBegin: @escaping () -> Void = { }, onDidEnd: @escaping () -> Void = { }) {
        self._drawing = drawing
        self.onDidBegin = onDidBegin
        self.onDidEnd = onDidEnd
    }
    
    public func makeCoordinator() -> Coordinator {
        .init(drawing: $drawing, onDidBegin: onDidBegin, onDidEnd: onDidEnd)
    }
    
    public func makeUIView(context: Context) -> PKCanvasView {
        let uiView = PKCanvasView()
        uiView.backgroundColor = .clear
        uiView.delegate = context.coordinator
        uiView.tool = PKInkingTool(.pen, color: .systemBlue, width: 0.5)
        #if targetEnvironment(simulator)
            uiView.drawingPolicy = .anyInput
        #endif
        uiView.drawing = drawing
        return uiView
    }
    
    public func updateUIView(_ uiView: PKCanvasView, context: Context) {
        if uiView.drawing != drawing {
            uiView.drawing = drawing
        }
        context.coordinator.picker.setVisible(true, forFirstResponder: uiView)
        context.coordinator.picker.addObserver(uiView)
        uiView.becomeFirstResponder()
    }
    
}

public class PKCanvasViewRepresentableCoordinator: NSObject, PKCanvasViewDelegate {
    
    let drawing: Binding<PKDrawing>
    
    let onDidBegin: () -> Void
    let onDidEnd: () -> Void
    
    let picker = PKToolPicker()

    init(drawing: Binding<PKDrawing>, onDidBegin: @escaping () -> Void, onDidEnd: @escaping () -> Void) {
        self.drawing = drawing
        self.onDidBegin = onDidBegin
        self.onDidEnd = onDidEnd
    }
    
    public func canvasViewDidBeginUsingTool(_ canvasView: PKCanvasView) {
        onDidBegin()
    }
    
    public func canvasViewDidEndUsingTool(_ canvasView: PKCanvasView) {
        onDidEnd()
    }
    
    public func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
        DispatchQueue.main.async {
            if self.drawing.wrappedValue != canvasView.drawing {
                self.drawing.wrappedValue = canvasView.drawing
            }
        }
    }
    
}

#Preview {
    @Previewable @State var drawing = PKDrawing()
    PKCanvasViewRepresentable(drawing: $drawing)
}
