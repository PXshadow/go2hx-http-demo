package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:structInit @:using(go._internal.internal.abi.Abi_type__static_extension.Type__static_extension) @:using(go._internal.internal.abi.Abi_type__static_extension.Type__static_extension) class Type_ {
    public var size_ : go.GoUIntptr = new go.GoUIntptr(0);
    public var ptrBytes : go.GoUIntptr = new go.GoUIntptr(0);
    public var hash : go.GoUInt32 = 0;
    public var tFlag : go._internal.internal.abi.Abi_tflag.TFlag = ((0 : go.GoUInt8) : go._internal.internal.abi.Abi_tflag.TFlag);
    public var align_ : go.GoUInt8 = 0;
    public var fieldAlign_ : go.GoUInt8 = 0;
    public var kind_ : go.GoUInt8 = 0;
    public var equal : (go._internal.unsafe.Unsafe.UnsafePointer, go._internal.unsafe.Unsafe.UnsafePointer) -> Bool = null;
    public var gCData : go.Pointer<go.GoUInt8> = (null : go.Pointer<go.GoUInt8>);
    public var str : go._internal.internal.abi.Abi_nameoff.NameOff = ((0 : go.GoInt32) : go._internal.internal.abi.Abi_nameoff.NameOff);
    public var ptrToThis : go._internal.internal.abi.Abi_typeoff.TypeOff = ((0 : go.GoInt32) : go._internal.internal.abi.Abi_typeoff.TypeOff);
    public function new(?size_:go.GoUIntptr, ?ptrBytes:go.GoUIntptr, ?hash:go.GoUInt32, ?tFlag:go._internal.internal.abi.Abi_tflag.TFlag, ?align_:go.GoUInt8, ?fieldAlign_:go.GoUInt8, ?kind_:go.GoUInt8, ?equal:(go._internal.unsafe.Unsafe.UnsafePointer, go._internal.unsafe.Unsafe.UnsafePointer) -> Bool, ?gCData:go.Pointer<go.GoUInt8>, ?str:go._internal.internal.abi.Abi_nameoff.NameOff, ?ptrToThis:go._internal.internal.abi.Abi_typeoff.TypeOff) {
        if (size_ != null) this.size_ = size_;
        if (ptrBytes != null) this.ptrBytes = ptrBytes;
        if (hash != null) this.hash = hash;
        if (tFlag != null) this.tFlag = tFlag;
        if (align_ != null) this.align_ = align_;
        if (fieldAlign_ != null) this.fieldAlign_ = fieldAlign_;
        if (kind_ != null) this.kind_ = kind_;
        if (equal != null) this.equal = equal;
        if (gCData != null) this.gCData = gCData;
        if (str != null) this.str = str;
        if (ptrToThis != null) this.ptrToThis = ptrToThis;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "size_", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false },
{ name : "ptrBytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false },
{ name : "hash", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "tFlag", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_tflagdottflag.__type__godot_internaldotinternaldotabidotAbi_tflagdotTFlag }, optional : false },
{ name : "align_", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false },
{ name : "fieldAlign_", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false },
{ name : "kind_", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false },
{ name : "equal", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(unsafepointer_kind), go._internal.internal.reflect.GoType.basic(unsafepointer_kind)] }, { get : () -> [go._internal.internal.reflect.GoType.basic(bool_kind)] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "gCData", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "str", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_nameoffdotnameoff.__type__godot_internaldotinternaldotabidotAbi_nameoffdotNameOff }, optional : false },
{ name : "ptrToThis", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_typeoffdottypeoff.__type__godot_internaldotinternaldotabidotAbi_typeoffdotTypeOff }, optional : false }])));
    public function __copy__() {
        return new Type_(
size_,
ptrBytes,
hash,
tFlag,
align_,
fieldAlign_,
kind_,
equal,
gCData,
str,
ptrToThis);
    }
}
