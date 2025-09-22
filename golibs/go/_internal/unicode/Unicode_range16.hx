package go._internal.unicode;
@:structInit @:using(go._internal.unicode.Unicode_range16_static_extension.Range16_static_extension) @:using(go._internal.unicode.Unicode_range16_static_extension.Range16_static_extension) class Range16 {
    public var lo : go.GoUInt16 = 0;
    public var hi : go.GoUInt16 = 0;
    public var stride : go.GoUInt16 = 0;
    public function new(?lo:go.GoUInt16, ?hi:go.GoUInt16, ?stride:go.GoUInt16) {
        if (lo != null) this.lo = lo;
        if (hi != null) this.hi = hi;
        if (stride != null) this.stride = stride;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "lo", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "hi", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "stride", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }])));
    public function __copy__() {
        return new Range16(lo, hi, stride);
    }
}
