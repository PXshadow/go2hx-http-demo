package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_t_ptrtype_static_extension.T_ptrType_static_extension) @:using(go._internal.reflect.Reflect_t_ptrtype_static_extension.T_ptrType_static_extension) class T_ptrType {
    @:embedded
    public var ptrType : go._internal.internal.abi.Abi_ptrtype.PtrType = ({} : go._internal.internal.abi.Abi_ptrtype.PtrType);
    public function new(?ptrType:go._internal.internal.abi.Abi_ptrtype.PtrType) {
        if (ptrType != null) this.ptrType = ptrType;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "ptrType", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_ptrtypedotptrtype.__type__godot_internaldotinternaldotabidotAbi_ptrtypedotPtrType }, optional : false }])));
    public var align(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_align():() -> go.GoInt return @:check32 this.ptrType.align;
    public var arrayType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_arrayType():() -> go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType> return @:check32 this.ptrType.arrayType;
    public var chanDir(get, never) : () -> go._internal.internal.abi.Abi_chandir.ChanDir;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_chanDir():() -> go._internal.internal.abi.Abi_chandir.ChanDir return @:check32 this.ptrType.chanDir;
    public var common(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_common():() -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check32 this.ptrType.common;
    public var exportedMethods(get, never) : () -> go.Slice<go._internal.internal.abi.Abi_method.Method>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_exportedMethods():() -> go.Slice<go._internal.internal.abi.Abi_method.Method> return @:check32 this.ptrType.exportedMethods;
    public var fieldAlign(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_fieldAlign():() -> go.GoInt return @:check32 this.ptrType.fieldAlign;
    public var funcType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_functype.FuncType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_funcType():() -> go.Ref<go._internal.internal.abi.Abi_functype.FuncType> return @:check32 this.ptrType.funcType;
    public var gcSlice(get, never) : (go.GoUIntptr, go.GoUIntptr) -> go.Slice<go.GoUInt8>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_gcSlice():(go.GoUIntptr, go.GoUIntptr) -> go.Slice<go.GoUInt8> return @:check32 this.ptrType.gcSlice;
    public var hasName(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_hasName():() -> Bool return @:check32 this.ptrType.hasName;
    public var ifaceIndir(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_ifaceIndir():() -> Bool return @:check32 this.ptrType.ifaceIndir;
    public var interfaceType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_interfaceType():() -> go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType> return @:check32 this.ptrType.interfaceType;
    public var isDirectIface(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_isDirectIface():() -> Bool return @:check32 this.ptrType.isDirectIface;
    public var key(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_key():() -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check32 this.ptrType.key;
    public var kind(get, never) : () -> go._internal.internal.abi.Abi_kind.Kind;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_kind():() -> go._internal.internal.abi.Abi_kind.Kind return @:check32 this.ptrType.kind;
    public var len(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_len():() -> go.GoInt return @:check32 this.ptrType.len;
    public var mapType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_maptype.MapType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_mapType():() -> go.Ref<go._internal.internal.abi.Abi_maptype.MapType> return @:check32 this.ptrType.mapType;
    public var numMethod(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_numMethod():() -> go.GoInt return @:check32 this.ptrType.numMethod;
    public var pointers(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_pointers():() -> Bool return @:check32 this.ptrType.pointers;
    public var size(get, never) : () -> go.GoUIntptr;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_size():() -> go.GoUIntptr return @:check32 this.ptrType.size;
    public var structType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_structtype.StructType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_structType():() -> go.Ref<go._internal.internal.abi.Abi_structtype.StructType> return @:check32 this.ptrType.structType;
    public var uncommon(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_uncommon():() -> go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> return @:check32 this.ptrType.uncommon;
    public function __copy__() {
        return new T_ptrType(ptrType);
    }
}
