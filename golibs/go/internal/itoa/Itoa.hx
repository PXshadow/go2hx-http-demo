package go.internal.itoa;
class Itoa {
    /**
        * Itoa converts val to a decimal string.
        * @see https://pkg.go.dev/internal/itoa/#Itoa
    **/
    static public inline function itoa(_val:go.GoInt):go.GoString return go._internal.internal.itoa.Itoa_itoa.itoa(_val);
    /**
        * Uitoa converts val to a decimal string.
        * @see https://pkg.go.dev/internal/itoa/#Uitoa
    **/
    static public inline function uitoa(_val:go.GoUInt):go.GoString return go._internal.internal.itoa.Itoa_uitoa.uitoa(_val);
}
