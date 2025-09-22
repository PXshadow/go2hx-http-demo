package go._internal.unicode;
@:structInit @:using(go._internal.unicode.Unicode_t_foldpair_static_extension.T_foldPair_static_extension) @:using(go._internal.unicode.Unicode_t_foldpair_static_extension.T_foldPair_static_extension) class T_foldPair {
    public var from : go.GoUInt16 = 0;
    public var to : go.GoUInt16 = 0;
    public function new(?from:go.GoUInt16, ?to:go.GoUInt16) {
        if (from != null) this.from = from;
        if (to != null) this.to = to;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "from", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "to", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }])));
    public function __copy__() {
        return new T_foldPair(from, to);
    }
}
