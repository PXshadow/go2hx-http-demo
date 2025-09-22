package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:structInit @:using(go._internal.internal.abi.Abi_structfield_static_extension.StructField_static_extension) @:using(go._internal.internal.abi.Abi_structfield_static_extension.StructField_static_extension) class StructField {
    public var name : go._internal.internal.abi.Abi_name.Name = ({} : go._internal.internal.abi.Abi_name.Name);
    public var typ : go.Ref<go._internal.internal.abi.Abi_type_.Type_> = (null : go.Ref<go._internal.internal.abi.Abi_type_.Type_>);
    public var offset : go.GoUIntptr = new go.GoUIntptr(0);
    public function new(?name:go._internal.internal.abi.Abi_name.Name, ?typ:go.Ref<go._internal.internal.abi.Abi_type_.Type_>, ?offset:go.GoUIntptr) {
        if (name != null) this.name = name;
        if (typ != null) this.typ = typ;
        if (offset != null) this.offset = offset;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "name", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_namedotname.__type__godot_internaldotinternaldotabidotAbi_namedotName }, optional : false }, { name : "typ", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_type_dottype_.__type__godot_internaldotinternaldotabidotAbi_type_dotType_ }) }, optional : false }, { name : "offset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }])));
    public function __copy__() {
        return new StructField(name, typ, offset);
    }
}
