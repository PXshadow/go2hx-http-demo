package go._internal.internal.reflectlite;
@:structInit @:using(go._internal.internal.reflectlite.Reflectlite_t_maptype_static_extension.T_mapType_static_extension) @:using(go._internal.internal.reflectlite.Reflectlite_t_maptype_static_extension.T_mapType_static_extension) class T_mapType {
    @:embedded
    public var _rtype : go._internal.internal.reflectlite.Reflectlite_t_rtype.T_rtype = ({} : go._internal.internal.reflectlite.Reflectlite_t_rtype.T_rtype);
    public var key : go.Ref<go._internal.internal.abi.Abi_type_.Type_> = (null : go.Ref<go._internal.internal.abi.Abi_type_.Type_>);
    public var elem : go.Ref<go._internal.internal.abi.Abi_type_.Type_> = (null : go.Ref<go._internal.internal.abi.Abi_type_.Type_>);
    public var bucket : go.Ref<go._internal.internal.abi.Abi_type_.Type_> = (null : go.Ref<go._internal.internal.abi.Abi_type_.Type_>);
    public var hasher : (go._internal.unsafe.Unsafe.UnsafePointer, go.GoUIntptr) -> go.GoUIntptr = null;
    public var keySize : go.GoUInt8 = 0;
    public var valueSize : go.GoUInt8 = 0;
    public var bucketSize : go.GoUInt16 = 0;
    public var flags : go.GoUInt32 = 0;
    public function new(?_rtype:go._internal.internal.reflectlite.Reflectlite_t_rtype.T_rtype, ?key:go.Ref<go._internal.internal.abi.Abi_type_.Type_>, ?elem:go.Ref<go._internal.internal.abi.Abi_type_.Type_>, ?bucket:go.Ref<go._internal.internal.abi.Abi_type_.Type_>, ?hasher:(go._internal.unsafe.Unsafe.UnsafePointer, go.GoUIntptr) -> go.GoUIntptr, ?keySize:go.GoUInt8, ?valueSize:go.GoUInt8, ?bucketSize:go.GoUInt16, ?flags:go.GoUInt32) {
        if (_rtype != null) this._rtype = _rtype;
        if (key != null) this.key = key;
        if (elem != null) this.elem = elem;
        if (bucket != null) this.bucket = bucket;
        if (hasher != null) this.hasher = hasher;
        if (keySize != null) this.keySize = keySize;
        if (valueSize != null) this.valueSize = valueSize;
        if (bucketSize != null) this.bucketSize = bucketSize;
        if (flags != null) this.flags = flags;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_rtype", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotreflectlitedotreflectlite_t_rtypedott_rtype.__type__godot_internaldotinternaldotreflectlitedotReflectlite_t_rtypedotT_rtype }, optional : false }, { name : "key", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_type_dottype_.__type__godot_internaldotinternaldotabidotAbi_type_dotType_ }) }, optional : false }, { name : "elem", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_type_dottype_.__type__godot_internaldotinternaldotabidotAbi_type_dotType_ }) }, optional : false }, { name : "bucket", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_type_dottype_.__type__godot_internaldotinternaldotabidotAbi_type_dotType_ }) }, optional : false }, { name : "hasher", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(unsafepointer_kind), go._internal.internal.reflect.GoType.basic(uintptr_kind)] }, { get : () -> [go._internal.internal.reflect.GoType.basic(uintptr_kind)] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "keySize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }, { name : "valueSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }, { name : "bucketSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "flags", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public var align(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_align():() -> go.GoInt return @:check32 this._rtype.align;
    public var arrayType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_arrayType():() -> go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType> return @:check32 this._rtype.arrayType;
    public var assignableTo(get, never) : go._internal.internal.reflectlite.Reflectlite_type_.Type_ -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_assignableTo():go._internal.internal.reflectlite.Reflectlite_type_.Type_ -> Bool return @:check31 (this._rtype ?? throw "null pointer dereference").assignableTo;
    public var chanDir(get, never) : () -> go._internal.internal.abi.Abi_chandir.ChanDir;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_chanDir():() -> go._internal.internal.abi.Abi_chandir.ChanDir return @:check32 this._rtype.chanDir;
    public var common(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_common():() -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check32 this._rtype.common;
    public var comparable_(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_comparable_():() -> Bool return @:check31 (this._rtype ?? throw "null pointer dereference").comparable_;
    public var exportedMethods(get, never) : () -> go.Slice<go._internal.internal.abi.Abi_method.Method>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_exportedMethods():() -> go.Slice<go._internal.internal.abi.Abi_method.Method> return @:check32 this._rtype.exportedMethods;
    public var fieldAlign(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_fieldAlign():() -> go.GoInt return @:check32 this._rtype.fieldAlign;
    public var funcType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_functype.FuncType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_funcType():() -> go.Ref<go._internal.internal.abi.Abi_functype.FuncType> return @:check32 this._rtype.funcType;
    public var gcSlice(get, never) : (go.GoUIntptr, go.GoUIntptr) -> go.Slice<go.GoUInt8>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_gcSlice():(go.GoUIntptr, go.GoUIntptr) -> go.Slice<go.GoUInt8> return @:check32 this._rtype.gcSlice;
    public var hasName(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_hasName():() -> Bool return @:check32 this._rtype.hasName;
    public var ifaceIndir(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_ifaceIndir():() -> Bool return @:check32 this._rtype.ifaceIndir;
    public var implements_(get, never) : go._internal.internal.reflectlite.Reflectlite_type_.Type_ -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_implements_():go._internal.internal.reflectlite.Reflectlite_type_.Type_ -> Bool return @:check31 (this._rtype ?? throw "null pointer dereference").implements_;
    public var in_(get, never) : go.GoInt -> go._internal.internal.reflectlite.Reflectlite_type_.Type_;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_in_():go.GoInt -> go._internal.internal.reflectlite.Reflectlite_type_.Type_ return @:check31 (this._rtype ?? throw "null pointer dereference").in_;
    public var interfaceType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_interfaceType():() -> go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType> return @:check32 this._rtype.interfaceType;
    public var isDirectIface(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_isDirectIface():() -> Bool return @:check32 this._rtype.isDirectIface;
    public var kind(get, never) : () -> go._internal.internal.abi.Abi_kind.Kind;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_kind():() -> go._internal.internal.abi.Abi_kind.Kind return @:check32 this._rtype.kind;
    public var len(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_len():() -> go.GoInt return @:check31 (this._rtype ?? throw "null pointer dereference").len;
    public var mapType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_maptype.MapType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_mapType():() -> go.Ref<go._internal.internal.abi.Abi_maptype.MapType> return @:check32 this._rtype.mapType;
    public var name(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_name():() -> go.GoString return @:check31 (this._rtype ?? throw "null pointer dereference").name;
    public var numField(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_numField():() -> go.GoInt return @:check31 (this._rtype ?? throw "null pointer dereference").numField;
    public var numIn(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_numIn():() -> go.GoInt return @:check31 (this._rtype ?? throw "null pointer dereference").numIn;
    public var numMethod(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_numMethod():() -> go.GoInt return @:check31 (this._rtype ?? throw "null pointer dereference").numMethod;
    public var numOut(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_numOut():() -> go.GoInt return @:check31 (this._rtype ?? throw "null pointer dereference").numOut;
    public var out(get, never) : go.GoInt -> go._internal.internal.reflectlite.Reflectlite_type_.Type_;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_out():go.GoInt -> go._internal.internal.reflectlite.Reflectlite_type_.Type_ return @:check31 (this._rtype ?? throw "null pointer dereference").out;
    public var pkgPath(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_pkgPath():() -> go.GoString return @:check31 (this._rtype ?? throw "null pointer dereference").pkgPath;
    public var pointers(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_pointers():() -> Bool return @:check32 this._rtype.pointers;
    public var size(get, never) : () -> go.GoUIntptr;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_size():() -> go.GoUIntptr return @:check32 this._rtype.size;
    public var string(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_string():() -> go.GoString return @:check31 (this._rtype ?? throw "null pointer dereference").string;
    public var structType(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_structtype.StructType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_structType():() -> go.Ref<go._internal.internal.abi.Abi_structtype.StructType> return @:check32 this._rtype.structType;
    public var uncommon(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_uncommon():() -> go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> return @:check32 this._rtype.uncommon;
    public var _common(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__common():() -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check31 (this._rtype ?? throw "null pointer dereference")._common;
    public var _exportedMethods(get, never) : () -> go.Slice<go._internal.internal.abi.Abi_method.Method>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__exportedMethods():() -> go.Slice<go._internal.internal.abi.Abi_method.Method> return @:check31 (this._rtype ?? throw "null pointer dereference")._exportedMethods;
    public var _nameOff(get, never) : go._internal.internal.abi.Abi_nameoff.NameOff -> go._internal.internal.abi.Abi_name.Name;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__nameOff():go._internal.internal.abi.Abi_nameoff.NameOff -> go._internal.internal.abi.Abi_name.Name return @:check31 (this._rtype ?? throw "null pointer dereference")._nameOff;
    public var _typeOff(get, never) : go._internal.internal.abi.Abi_typeoff.TypeOff -> go.Ref<go._internal.internal.abi.Abi_type_.Type_>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__typeOff():go._internal.internal.abi.Abi_typeoff.TypeOff -> go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:check31 (this._rtype ?? throw "null pointer dereference")._typeOff;
    public var _uncommon(get, never) : () -> go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__uncommon():() -> go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> return @:check31 (this._rtype ?? throw "null pointer dereference")._uncommon;
    public function __copy__() {
        return new T_mapType(_rtype, key, elem, bucket, hasher, keySize, valueSize, bucketSize, flags);
    }
}
