package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
@:structInit @:using(go._internal.sort.Sort_t_reverse_static_extension.T_reverse_static_extension) @:using(go._internal.sort.Sort_t_reverse_static_extension.T_reverse_static_extension) class T_reverse {
    @:embedded
    public var interface_ : go._internal.sort.Sort_interface.Interface = (null : go._internal.sort.Sort_interface.Interface);
    public function new(?interface_:go._internal.sort.Sort_interface.Interface) {
        if (interface_ != null) this.interface_ = interface_;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "interface_", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsortdotsort_interfacedotinterface.__type__godot_internaldotsortdotSort_interfacedotInterface }, optional : false }])));
    public var len(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_len():() -> go.GoInt return @:check31 (this.interface_ ?? throw "null pointer dereference").len;
    public var swap(get, never) : (go.GoInt, go.GoInt) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_swap():(go.GoInt, go.GoInt) -> Void return @:check31 (this.interface_ ?? throw "null pointer dereference").swap;
    public function __copy__() {
        return new T_reverse(interface_);
    }
}
