package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:structInit @:using(go._internal.internal.abi.Abi_uncommontype_static_extension.UncommonType_static_extension) @:using(go._internal.internal.abi.Abi_uncommontype_static_extension.UncommonType_static_extension) class UncommonType {
    public var pkgPath : go._internal.internal.abi.Abi_nameoff.NameOff = ((0 : go.GoInt32) : go._internal.internal.abi.Abi_nameoff.NameOff);
    public var mcount : go.GoUInt16 = 0;
    public var xcount : go.GoUInt16 = 0;
    public var moff : go.GoUInt32 = 0;
    @:optional
    public var __0 : go.GoUInt32 = 0;
    public function new(?pkgPath:go._internal.internal.abi.Abi_nameoff.NameOff, ?mcount:go.GoUInt16, ?xcount:go.GoUInt16, ?moff:go.GoUInt32, ?__0:go.GoUInt32) {
        if (pkgPath != null) this.pkgPath = pkgPath;
        if (mcount != null) this.mcount = mcount;
        if (xcount != null) this.xcount = xcount;
        if (moff != null) this.moff = moff;
        if (__0 != null) this.__0 = __0;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "pkgPath", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_nameoffdotnameoff.__type__godot_internaldotinternaldotabidotAbi_nameoffdotNameOff }, optional : false }, { name : "mcount", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "xcount", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "moff", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "__0", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public function __copy__() {
        return new UncommonType(pkgPath, mcount, xcount, moff, __0);
    }
}
