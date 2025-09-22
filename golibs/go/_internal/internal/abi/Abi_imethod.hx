package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:structInit @:using(go._internal.internal.abi.Abi_imethod_static_extension.Imethod_static_extension) @:using(go._internal.internal.abi.Abi_imethod_static_extension.Imethod_static_extension) class Imethod {
    public var name : go._internal.internal.abi.Abi_nameoff.NameOff = ((0 : go.GoInt32) : go._internal.internal.abi.Abi_nameoff.NameOff);
    public var typ : go._internal.internal.abi.Abi_typeoff.TypeOff = ((0 : go.GoInt32) : go._internal.internal.abi.Abi_typeoff.TypeOff);
    public function new(?name:go._internal.internal.abi.Abi_nameoff.NameOff, ?typ:go._internal.internal.abi.Abi_typeoff.TypeOff) {
        if (name != null) this.name = name;
        if (typ != null) this.typ = typ;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "name", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_nameoffdotnameoff.__type__godot_internaldotinternaldotabidotAbi_nameoffdotNameOff }, optional : false }, { name : "typ", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_typeoffdottypeoff.__type__godot_internaldotinternaldotabidotAbi_typeoffdotTypeOff }, optional : false }])));
    public function __copy__() {
        return new Imethod(name, typ);
    }
}
