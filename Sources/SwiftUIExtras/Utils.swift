import SwiftUI

extension ForEach where Content: View {
    
    @_disfavoredOverload
    public init<C>(
        _ data: EnumeratedSequence<C>,
        @ViewBuilder content: @escaping (EnumeratedSequence<C>.Element) -> Content
    )
    where
        Data == [EnumeratedSequence<C>.Element],
        ID == Int,
        C : RandomAccessCollection
    {
        self.init(Array(data), id: \.offset, content: content)
    }
    
//    @_disfavoredOverload
//    public init<C>(
//        _ data: C,
//        @ViewBuilder content: @escaping (EnumeratedSequence<C>.Element) -> Content
//    )
//    where
//        Data == [EnumeratedSequence<C>.Element],
//        ID == Int,
//        C : RandomAccessCollection
//    {
//        self.init(Array(data.enumerated()), id: \.offset, content: content)
//    }
}

extension _VariadicView_Children.Element {
    
    var traits: [Any] {
        Mirror(reflecting: self).descendant("traits", "storage") as? [Any] ?? []
    }
    
    func tag<Value: Hashable>(as _: Value.Type) -> Value? {
        for trait in self.traits {
            if Value.self is ExpressibleByNilLiteral.Type {
                if let tag = Mirror(reflecting: trait).descendant("value", "some", "tagged", "some") as? Value {
                    return tag
                }
            } else {
                if let tag = Mirror(reflecting: trait).descendant("value", "tagged") as? Value {
                    return tag
                }
                if let tag = Mirror(reflecting: trait).descendant("value", "some", "tagged") as? Value {
                    return tag
                }
            }
        }
        return nil
    }
    
}

extension Int: @retroactive Identifiable {
    public var id: Int { self }
}

extension String: @retroactive Identifiable {
    public var id: String { self }
}

extension JSONDecoder {
    
    public func decode<T: Decodable>(from file: String) -> [T] {
        guard let url = Bundle.main.url(forResource: file, withExtension: nil) else {
            print("Failed to locate '\(file)' in bundle.")
            return []
        }
        guard let data = try? Data(contentsOf: url) else {
            print("Failed to load '\(file)' from bundle.")
            return []
        }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = dateDecodingStrategy
        decoder.keyDecodingStrategy = keyDecodingStrategy
        do {
            return try decode([T].self, from: data)
        } catch DecodingError.keyNotFound(let key, let context) {
            print("Failed to decode '\(file)' from bundle due to missing key '\(key.stringValue)' not found – \(context.debugDescription)")
            return []
        } catch DecodingError.typeMismatch(_, let context) {
            print("Failed to decode '\(file)' from bundle due to type mismatch – \(context.debugDescription)")
            return []
        } catch DecodingError.valueNotFound(let type, let context) {
            print("Failed to decode '\(file)' from bundle due to missing \(type) value – \(context.debugDescription)")
            return []
        } catch DecodingError.dataCorrupted(_) {
            print("Failed to decode '\(file)' from bundle because it appears to be invalid JSON")
            return []
        } catch {
            print("Failed to decode '\(file)' from bundle: \(error.localizedDescription)")
            return []
        }
    }
    
}

extension Array where Element: Decodable {
    public static func decode(
        from file: String,
        dateDecodingStrategy: JSONDecoder.DateDecodingStrategy = .deferredToDate,
        keyDecodingStrategy: JSONDecoder.KeyDecodingStrategy = .useDefaultKeys
    ) -> Self {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = dateDecodingStrategy
        decoder.keyDecodingStrategy = keyDecodingStrategy
        return decoder.decode(from: file)
    }
}
