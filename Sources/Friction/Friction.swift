@frozen public enum Friction {}

extension Friction: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension() }
}

extension Friction {
    public typealias Value<Scalar> = Tagged<Friction, Scalar>
}
