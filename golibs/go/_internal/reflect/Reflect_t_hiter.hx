package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_t_hiter_static_extension.T_hiter_static_extension) @:using(go._internal.reflect.Reflect_t_hiter_static_extension.T_hiter_static_extension) class T_hiter {
    public var b : go.GoUInt8 = 0;
    public function new(?b:go.GoUInt8) {
        if (b != null) this.b = b;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "b", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }])));
    public function __copy__() {
        return new T_hiter(b);
    }
}
