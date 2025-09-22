package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:structInit @:using(go._internal.internal.abi.Abi_t_uncommon___localname___u_8423_static_extension.T_uncommon___localname___u_8423_static_extension) class T_uncommon___localname___u_8423 {
    @:embedded
    public var funcType : go._internal.internal.abi.Abi_functype.FuncType = ({} : go._internal.internal.abi.Abi_functype.FuncType);
    public var _u : go._internal.internal.abi.Abi_uncommontype.UncommonType = ({} : go._internal.internal.abi.Abi_uncommontype.UncommonType);
    public function new(?funcType:go._internal.internal.abi.Abi_functype.FuncType, ?_u:go._internal.internal.abi.Abi_uncommontype.UncommonType) {
        if (funcType != null) this.funcType = funcType;
        if (_u != null) this._u = _u;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "funcType", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_functypedotfunctype.__type__godot_internaldotinternaldotabidotAbi_functypedotFuncType }, optional : false }, { name : "_u", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType }, optional : false }])));
    public var align(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    public function get_align():() -> go.GoInt return @:check32 this.funcType.align;
    public var arrayType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType>;
    @:embedded
    @:embeddededffieldsffun
    public function get_arrayType():() -> go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType> return @:check32 this.funcType.arrayType;
    public var chanDir(get, never) : () -> go._internal.internal.abi.Abi_chandir.ChanDir;
    @:embedded
    @:embeddededffieldsffun
    public function get_chanDir():() -> go._internal.internal.abi.Abi_chandir.ChanDir return @:check32 this.funcType.chanDir;
    public var common(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    public function get_common():() -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check32 this.funcType.common;
    public var elem(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    public function get_elem():() -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check32 this.funcType.elem;
    public var exportedMethods(get, never) : () -> go.Slice<go._internal.internal.abi.Abi_method.Method>;
    @:embedded
    @:embeddededffieldsffun
    public function get_exportedMethods():() -> go.Slice<go._internal.internal.abi.Abi_method.Method> return @:check32 this.funcType.exportedMethods;
    public var fieldAlign(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    public function get_fieldAlign():() -> go.GoInt return @:check32 this.funcType.fieldAlign;
    public var gcSlice(get, never) : (go.GoUIntptr, go.GoUIntptr) -> go.Slice<go.GoUInt8>;
    @:embedded
    @:embeddededffieldsffun
    public function get_gcSlice():(go.GoUIntptr, go.GoUIntptr) -> go.Slice<go.GoUInt8> return @:check32 this.funcType.gcSlice;
    public var hasName(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    public function get_hasName():() -> Bool return @:check32 this.funcType.hasName;
    public var ifaceIndir(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    public function get_ifaceIndir():() -> Bool return @:check32 this.funcType.ifaceIndir;
    public var in_(get, never) : go.GoInt -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    public function get_in_():go.GoInt -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check32 this.funcType.in_;
    public var inSlice(get, never) : () -> go.Slice<go.Ref<go._internal.internal.abi.Abi_type_.Type_>>;
    @:embedded
    @:embeddededffieldsffun
    public function get_inSlice():() -> go.Slice<go.Ref<go._internal.internal.abi.Abi_type_.Type_>> return @:check32 this.funcType.inSlice;
    public var interfaceType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType>;
    @:embedded
    @:embeddededffieldsffun
    public function get_interfaceType():() -> go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType> return @:check32 this.funcType.interfaceType;
    public var isDirectIface(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    public function get_isDirectIface():() -> Bool return @:check32 this.funcType.isDirectIface;
    public var isVariadic(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    public function get_isVariadic():() -> Bool return @:check32 this.funcType.isVariadic;
    public var key(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    public function get_key():() -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check32 this.funcType.key;
    public var kind(get, never) : () -> go._internal.internal.abi.Abi_kind.Kind;
    @:embedded
    @:embeddededffieldsffun
    public function get_kind():() -> go._internal.internal.abi.Abi_kind.Kind return @:check32 this.funcType.kind;
    public var len(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    public function get_len():() -> go.GoInt return @:check32 this.funcType.len;
    public var mapType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_maptype.MapType>;
    @:embedded
    @:embeddededffieldsffun
    public function get_mapType():() -> go.Ref<go._internal.internal.abi.Abi_maptype.MapType> return @:check32 this.funcType.mapType;
    public var numIn(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    public function get_numIn():() -> go.GoInt return @:check32 this.funcType.numIn;
    public var numMethod(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    public function get_numMethod():() -> go.GoInt return @:check32 this.funcType.numMethod;
    public var numOut(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    public function get_numOut():() -> go.GoInt return @:check32 this.funcType.numOut;
    public var out(get, never) : go.GoInt -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    public function get_out():go.GoInt -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check32 this.funcType.out;
    public var outSlice(get, never) : () -> go.Slice<go.Ref<go._internal.internal.abi.Abi_type_.Type_>>;
    @:embedded
    @:embeddededffieldsffun
    public function get_outSlice():() -> go.Slice<go.Ref<go._internal.internal.abi.Abi_type_.Type_>> return @:check32 this.funcType.outSlice;
    public var pointers(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    public function get_pointers():() -> Bool return @:check32 this.funcType.pointers;
    public var size(get, never) : () -> go.GoUIntptr;
    @:embedded
    @:embeddededffieldsffun
    public function get_size():() -> go.GoUIntptr return @:check32 this.funcType.size;
    public var structType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_structtype.StructType>;
    @:embedded
    @:embeddededffieldsffun
    public function get_structType():() -> go.Ref<go._internal.internal.abi.Abi_structtype.StructType> return @:check32 this.funcType.structType;
    public var uncommon(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>;
    @:embedded
    @:embeddededffieldsffun
    public function get_uncommon():() -> go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> return @:check32 this.funcType.uncommon;
    public function __copy__() {
        return new T_uncommon___localname___u_8423(funcType, _u);
    }
}
