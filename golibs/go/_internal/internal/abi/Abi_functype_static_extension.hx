package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.internal.abi.Abi.FuncType_asInterface) class FuncType_static_extension {
    @:keep
    @:tdfield
    static public function isVariadic( _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType>):Bool {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L539"
        return ((@:checkr _t ?? throw "null pointer dereference").outCount & (32768 : go.GoUInt16) : go.GoUInt16) != ((0 : go.GoUInt16));
    }
    @:keep
    @:tdfield
    static public function outSlice( _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType>):go.Slice<go.Ref<go._internal.internal.abi.Abi_type_.Type_>> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType> = _t;
        var _outCount = (_t.numOut() : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L528"
        if (_outCount == ((0 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L529"
            return (null : go.Slice<go.Ref<go._internal.internal.abi.Abi_type_.Type_>>);
        };
        var _uadd = (go._internal.unsafe.Unsafe_sizeof.sizeof(new go.AnyInterface(go.Go.asInterface((_t : go._internal.internal.abi.Abi_functype.FuncType), _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_functypedotfunctype.__type__godot_internaldotinternaldotabidotAbi_functypedotFuncType), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_functypedotfunctype.__type__godot_internaldotinternaldotabidotAbi_functypedotFuncType))) : go.GoUIntptr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L532"
        if (((@:checkr _t ?? throw "null pointer dereference").type.tFlag & (1 : go._internal.internal.abi.Abi_tflag.TFlag) : go._internal.internal.abi.Abi_tflag.TFlag) != ((0 : go._internal.internal.abi.Abi_tflag.TFlag))) {
            _uadd = (_uadd + (go._internal.unsafe.Unsafe_sizeof.sizeof(new go.AnyInterface(go.Go.asInterface((new go._internal.internal.abi.Abi_uncommontype.UncommonType() : go._internal.internal.abi.Abi_uncommontype.UncommonType), _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType)))) : go.GoUIntptr);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L535"
        return ((go._internal.internal.abi.Abi__addchecked._addChecked((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer), _uadd, ("outCount > 0" : go.GoString)).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go.GoArray<go.Ref<go._internal.internal.abi.Abi_type_.Type_>>>).__slice__((@:checkr _t ?? throw "null pointer dereference").inCount, ((@:checkr _t ?? throw "null pointer dereference").inCount + _outCount : go.GoUInt16), ((@:checkr _t ?? throw "null pointer dereference").inCount + _outCount : go.GoUInt16)) : go.Slice<go.Ref<go._internal.internal.abi.Abi_type_.Type_>>);
    }
    @:keep
    @:tdfield
    static public function inSlice( _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType>):go.Slice<go.Ref<go._internal.internal.abi.Abi_type_.Type_>> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType> = _t;
        var _uadd = (go._internal.unsafe.Unsafe_sizeof.sizeof(new go.AnyInterface(go.Go.asInterface((_t : go._internal.internal.abi.Abi_functype.FuncType), _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_functypedotfunctype.__type__godot_internaldotinternaldotabidotAbi_functypedotFuncType), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_functypedotfunctype.__type__godot_internaldotinternaldotabidotAbi_functypedotFuncType))) : go.GoUIntptr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L518"
        if (((@:checkr _t ?? throw "null pointer dereference").type.tFlag & (1 : go._internal.internal.abi.Abi_tflag.TFlag) : go._internal.internal.abi.Abi_tflag.TFlag) != ((0 : go._internal.internal.abi.Abi_tflag.TFlag))) {
            _uadd = (_uadd + (go._internal.unsafe.Unsafe_sizeof.sizeof(new go.AnyInterface(go.Go.asInterface((new go._internal.internal.abi.Abi_uncommontype.UncommonType() : go._internal.internal.abi.Abi_uncommontype.UncommonType), _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_uncommontypedotuncommontype.__type__godot_internaldotinternaldotabidotAbi_uncommontypedotUncommonType)))) : go.GoUIntptr);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L521"
        if ((@:checkr _t ?? throw "null pointer dereference").inCount == ((0 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L522"
            return (null : go.Slice<go.Ref<go._internal.internal.abi.Abi_type_.Type_>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L524"
        return ((go._internal.internal.abi.Abi__addchecked._addChecked((new go.AnyInterface(_t, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer), _uadd, ("t.inCount > 0" : go.GoString)).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go.GoArray<go.Ref<go._internal.internal.abi.Abi_type_.Type_>>>).__slice__(0, (@:checkr _t ?? throw "null pointer dereference").inCount, (@:checkr _t ?? throw "null pointer dereference").inCount) : go.Slice<go.Ref<go._internal.internal.abi.Abi_type_.Type_>>);
    }
    @:keep
    @:tdfield
    static public function out( _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType>, _i:go.GoInt):go.Ref<go._internal.internal.abi.Abi_type_.Type_> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L513"
        return (_t.outSlice()[(_i : go.GoInt)]);
    }
    @:keep
    @:tdfield
    static public function numOut( _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType>):go.GoInt {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L509"
        return (((@:checkr _t ?? throw "null pointer dereference").outCount & (32767 : go.GoUInt16) : go.GoUInt16) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function numIn( _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType>):go.GoInt {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L505"
        return ((@:checkr _t ?? throw "null pointer dereference").inCount : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function in_( _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType>, _i:go.GoInt):go.Ref<go._internal.internal.abi.Abi_type_.Type_> {
        @:recv var _t:go.Ref<go._internal.internal.abi.Abi_functype.FuncType> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L501"
        return _t.inSlice()[(_i : go.GoInt)];
    }
    @:embedded
    @:embeddededffieldsffun
    public static function uncommon( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> return @:_5 __self__.uncommon();
    @:embedded
    @:embeddededffieldsffun
    public static function structType( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.Ref<go._internal.internal.abi.Abi_structtype.StructType> return @:_5 __self__.structType();
    @:embedded
    @:embeddededffieldsffun
    public static function size( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.GoUIntptr return @:_5 __self__.size();
    @:embedded
    @:embeddededffieldsffun
    public static function pointers( __self__:go._internal.internal.abi.Abi_functype.FuncType):Bool return @:_5 __self__.pointers();
    @:embedded
    @:embeddededffieldsffun
    public static function numMethod( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.GoInt return @:_5 __self__.numMethod();
    @:embedded
    @:embeddededffieldsffun
    public static function mapType( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.Ref<go._internal.internal.abi.Abi_maptype.MapType> return @:_5 __self__.mapType();
    @:embedded
    @:embeddededffieldsffun
    public static function len( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.GoInt return @:_5 __self__.len();
    @:embedded
    @:embeddededffieldsffun
    public static function kind( __self__:go._internal.internal.abi.Abi_functype.FuncType):go._internal.internal.abi.Abi_kind.Kind return @:_5 __self__.kind();
    @:embedded
    @:embeddededffieldsffun
    public static function key( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:_5 __self__.key();
    @:embedded
    @:embeddededffieldsffun
    public static function isDirectIface( __self__:go._internal.internal.abi.Abi_functype.FuncType):Bool return @:_5 __self__.isDirectIface();
    @:embedded
    @:embeddededffieldsffun
    public static function interfaceType( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType> return @:_5 __self__.interfaceType();
    @:embedded
    @:embeddededffieldsffun
    public static function ifaceIndir( __self__:go._internal.internal.abi.Abi_functype.FuncType):Bool return @:_5 __self__.ifaceIndir();
    @:embedded
    @:embeddededffieldsffun
    public static function hasName( __self__:go._internal.internal.abi.Abi_functype.FuncType):Bool return @:_5 __self__.hasName();
    @:embedded
    @:embeddededffieldsffun
    public static function gcSlice( __self__:go._internal.internal.abi.Abi_functype.FuncType, _0:go.GoUIntptr, _1:go.GoUIntptr):go.Slice<go.GoUInt8> return @:_5 __self__.gcSlice(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function funcType( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.Ref<go._internal.internal.abi.Abi_functype.FuncType> return @:_5 __self__.funcType();
    @:embedded
    @:embeddededffieldsffun
    public static function fieldAlign( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.GoInt return @:_5 __self__.fieldAlign();
    @:embedded
    @:embeddededffieldsffun
    public static function exportedMethods( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.Slice<go._internal.internal.abi.Abi_method.Method> return @:_5 __self__.exportedMethods();
    @:embedded
    @:embeddededffieldsffun
    public static function elem( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:_5 __self__.elem();
    @:embedded
    @:embeddededffieldsffun
    public static function common( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:_5 __self__.common();
    @:embedded
    @:embeddededffieldsffun
    public static function chanDir( __self__:go._internal.internal.abi.Abi_functype.FuncType):go._internal.internal.abi.Abi_chandir.ChanDir return @:_5 __self__.chanDir();
    @:embedded
    @:embeddededffieldsffun
    public static function arrayType( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType> return @:_5 __self__.arrayType();
    @:embedded
    @:embeddededffieldsffun
    public static function align( __self__:go._internal.internal.abi.Abi_functype.FuncType):go.GoInt return @:_5 __self__.align();
}
