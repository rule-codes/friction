import Friction
import Quantity_Test_Support
import Testing

enum `Friction Tests` {}

extension `Friction Tests` {
    @Suite struct `Friction is a kind of quantity in one (a pure number)` {
        @Test func `Its dimension is one`() {
            #expect(Friction.dimension == Quantity.Dimension())
        }

        @Test func `An amount given in one (a pure number) keeps its scalar`() {
            #expect(Friction.amount(2.5).underlying == 2.5)
        }

        @Test func `An amount of friction is laid out exactly as its scalar`() {
            #expect(MemoryLayout<Friction.Value<Double>>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Friction.Value<Double>>.stride == MemoryLayout<Double>.stride)
            #expect(MemoryLayout<Friction.Value<Double>>.alignment == MemoryLayout<Double>.alignment)
        }
    }

    enum Sibling: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension() }
    }

    @Suite struct `Amounts of friction add, scale and compare as quantity gives every kind` {
        @Test func `Amounts of friction add as quantity gives every kind`() {
            #expect(Quantity.Laws.addition(Friction.self, 2.5, 4.0))
        }

        @Test func `Amounts of friction scale as quantity gives every kind`() {
            #expect(Quantity.Laws.scaling(Friction.self, 2.5, by: 3.0))
        }

        @Test func `Amounts of friction compare as their scalars do`() {
            #expect(Friction.amount(1.0) < Friction.amount(2.0))
            #expect(Friction.amount(2.0) == Friction.amount(2.0))
        }

        @Test func `Amounts of friction never mix with another kind of the same dimension`() {
            #expect(Sibling.dimension == Friction.dimension)
            #expect(Friction.Value<Double>.self != Tagged<Sibling, Double>.self)
        }
    }
}
