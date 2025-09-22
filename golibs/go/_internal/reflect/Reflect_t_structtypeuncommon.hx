package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_t_structtypeuncommon_static_extension.T_structTypeUncommon_static_extension) @:using(go._internal.reflect.Reflect_t_structtypeuncommon_static_extension.T_structTypeUncommon_static_extension) class T_structTypeUncommon {
    @:embedded
    public var _structType : go._internal.reflect.Reflect_t_structtype.T_structType = ({} : go._internal.reflect.Reflect_t_structtype.T_structType);
    public function new(?_structType:go._internal.reflect.Reflect_t_structtype.T_structType) {
        if (_structType != null) this._structType = _structType;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_structType", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_t_structtypedott_structtype.__type__godot_internaldotreflectdotReflect_t_structtypedotT_structType }, optional : false }])));
    public var align(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_align():() -> go.GoInt return @:check32 this._structType.align;
    public var arrayType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_arrayType():() -> go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType> return @:check32 this._structType.arrayType;
    public var chanDir(get, never) : () -> go._internal.internal.abi.Abi_chandir.ChanDir;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_chanDir():() -> go._internal.internal.abi.Abi_chandir.ChanDir return @:check32 this._structType.chanDir;
    public var common(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_common():() -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check32 this._structType.common;
    public var elem(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_elem():() -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check32 this._structType.elem;
    public var exportedMethods(get, never) : () -> go.Slice<go._internal.internal.abi.Abi_method.Method>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_exportedMethods():() -> go.Slice<go._internal.internal.abi.Abi_method.Method> return @:check32 this._structType.exportedMethods;
    public var field(get, never) : go.GoInt -> go._internal.reflect.Reflect_structfield.StructField;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_field():go.GoInt -> go._internal.reflect.Reflect_structfield.StructField return @:check32 this._structType.field;
    public var fieldAlign(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_fieldAlign():() -> go.GoInt return @:check32 this._structType.fieldAlign;
    public var fieldByIndex(get, never) : go.Slice<go.GoInt> -> go._internal.reflect.Reflect_structfield.StructField;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_fieldByIndex():go.Slice<go.GoInt> -> go._internal.reflect.Reflect_structfield.StructField return @:check32 this._structType.fieldByIndex;
    public var fieldByName(get, never) : go.GoString -> { var _0 : go._internal.reflect.Reflect_structfield.StructField; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_fieldByName():go.GoString -> { var _0 : go._internal.reflect.Reflect_structfield.StructField; var _1 : Bool; } return @:check32 this._structType.fieldByName;
    public var fieldByNameFunc(get, never) : (go.GoString -> Bool) -> { var _0 : go._internal.reflect.Reflect_structfield.StructField; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_fieldByNameFunc():(go.GoString -> Bool) -> { var _0 : go._internal.reflect.Reflect_structfield.StructField; var _1 : Bool; } return @:check32 this._structType.fieldByNameFunc;
    public var funcType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_functype.FuncType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_funcType():() -> go.Ref<go._internal.internal.abi.Abi_functype.FuncType> return @:check32 this._structType.funcType;
    public var gcSlice(get, never) : (go.GoUIntptr, go.GoUIntptr) -> go.Slice<go.GoUInt8>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_gcSlice():(go.GoUIntptr, go.GoUIntptr) -> go.Slice<go.GoUInt8> return @:check32 this._structType.gcSlice;
    public var hasName(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_hasName():() -> Bool return @:check32 this._structType.hasName;
    public var ifaceIndir(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_ifaceIndir():() -> Bool return @:check32 this._structType.ifaceIndir;
    public var interfaceType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_interfaceType():() -> go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType> return @:check32 this._structType.interfaceType;
    public var isDirectIface(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_isDirectIface():() -> Bool return @:check32 this._structType.isDirectIface;
    public var key(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_key():() -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check32 this._structType.key;
    public var kind(get, never) : () -> go._internal.internal.abi.Abi_kind.Kind;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_kind():() -> go._internal.internal.abi.Abi_kind.Kind return @:check32 this._structType.kind;
    public var len(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_len():() -> go.GoInt return @:check32 this._structType.len;
    public var mapType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_maptype.MapType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_mapType():() -> go.Ref<go._internal.internal.abi.Abi_maptype.MapType> return @:check32 this._structType.mapType;
    public var numMethod(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_numMethod():() -> go.GoInt return @:check32 this._structType.numMethod;
    public var pointers(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_pointers():() -> Bool return @:check32 this._structType.pointers;
    public var size(get, never) : () -> go.GoUIntptr;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_size():() -> go.GoUIntptr return @:check32 this._structType.size;
    public var uncommon(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_uncommon():() -> go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> return @:check32 this._structType.uncommon;
    public function __copy__() {
        return new T_structTypeUncommon(_structType);
    }
}
