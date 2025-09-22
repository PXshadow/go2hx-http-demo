package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:structInit @:using(go._internal.internal.abi.Abi_method_static_extension.Method_static_extension) @:using(go._internal.internal.abi.Abi_method_static_extension.Method_static_extension) class Method {
    public var name : go._internal.internal.abi.Abi_nameoff.NameOff = ((0 : go.GoInt32) : go._internal.internal.abi.Abi_nameoff.NameOff);
    public var mtyp : go._internal.internal.abi.Abi_typeoff.TypeOff = ((0 : go.GoInt32) : go._internal.internal.abi.Abi_typeoff.TypeOff);
    public var ifn : go._internal.internal.abi.Abi_textoff.TextOff = ((0 : go.GoInt32) : go._internal.internal.abi.Abi_textoff.TextOff);
    public var tfn : go._internal.internal.abi.Abi_textoff.TextOff = ((0 : go.GoInt32) : go._internal.internal.abi.Abi_textoff.TextOff);
    public function new(?name:go._internal.internal.abi.Abi_nameoff.NameOff, ?mtyp:go._internal.internal.abi.Abi_typeoff.TypeOff, ?ifn:go._internal.internal.abi.Abi_textoff.TextOff, ?tfn:go._internal.internal.abi.Abi_textoff.TextOff) {
        if (name != null) this.name = name;
        if (mtyp != null) this.mtyp = mtyp;
        if (ifn != null) this.ifn = ifn;
        if (tfn != null) this.tfn = tfn;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "name", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_nameoffdotnameoff.__type__godot_internaldotinternaldotabidotAbi_nameoffdotNameOff }, optional : false }, { name : "mtyp", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_typeoffdottypeoff.__type__godot_internaldotinternaldotabidotAbi_typeoffdotTypeOff }, optional : false }, { name : "ifn", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_textoffdottextoff.__type__godot_internaldotinternaldotabidotAbi_textoffdotTextOff }, optional : false }, { name : "tfn", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_textoffdottextoff.__type__godot_internaldotinternaldotabidotAbi_textoffdotTextOff }, optional : false }])));
    public function __copy__() {
        return new Method(name, mtyp, ifn, tfn);
    }
}
