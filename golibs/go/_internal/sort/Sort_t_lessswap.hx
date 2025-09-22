package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
@:structInit @:using(go._internal.sort.Sort_t_lessswap_static_extension.T_lessSwap_static_extension) @:using(go._internal.sort.Sort_t_lessswap_static_extension.T_lessSwap_static_extension) class T_lessSwap {
    public var less : (go.GoInt, go.GoInt) -> Bool = null;
    public var swap : (go.GoInt, go.GoInt) -> Void = null;
    public function new(?less:(go.GoInt, go.GoInt) -> Bool, ?swap:(go.GoInt, go.GoInt) -> Void) {
        if (less != null) this.less = less;
        if (swap != null) this.swap = swap;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "less", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(int_kind), go._internal.internal.reflect.GoType.basic(int_kind)] }, { get : () -> [go._internal.internal.reflect.GoType.basic(bool_kind)] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "swap", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(int_kind), go._internal.internal.reflect.GoType.basic(int_kind)] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new T_lessSwap(less, swap);
    }
}
