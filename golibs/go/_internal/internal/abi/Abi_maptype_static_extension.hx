package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.internal.abi.Abi.MapType_asInterface) class MapType_static_extension {
    @:keep
    @:tdfield
    static public function hashMightPanic( _mt:go.Ref<go._internal.internal.abi.Abi_maptype.MapType>):Bool {
        @:recv var _mt:go.Ref<go._internal.internal.abi.Abi_maptype.MapType> = _mt;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L468"
        return ((@:checkr _mt ?? throw "null pointer dereference").flags & (16u32 : go.GoUInt32) : go.GoUInt32) != ((0u32 : go.GoUInt32));
    }
    @:keep
    @:tdfield
    static public function needKeyUpdate( _mt:go.Ref<go._internal.internal.abi.Abi_maptype.MapType>):Bool {
        @:recv var _mt:go.Ref<go._internal.internal.abi.Abi_maptype.MapType> = _mt;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L465"
        return ((@:checkr _mt ?? throw "null pointer dereference").flags & (8u32 : go.GoUInt32) : go.GoUInt32) != ((0u32 : go.GoUInt32));
    }
    @:keep
    @:tdfield
    static public function reflexiveKey( _mt:go.Ref<go._internal.internal.abi.Abi_maptype.MapType>):Bool {
        @:recv var _mt:go.Ref<go._internal.internal.abi.Abi_maptype.MapType> = _mt;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L462"
        return ((@:checkr _mt ?? throw "null pointer dereference").flags & (4u32 : go.GoUInt32) : go.GoUInt32) != ((0u32 : go.GoUInt32));
    }
    @:keep
    @:tdfield
    static public function indirectElem( _mt:go.Ref<go._internal.internal.abi.Abi_maptype.MapType>):Bool {
        @:recv var _mt:go.Ref<go._internal.internal.abi.Abi_maptype.MapType> = _mt;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L459"
        return ((@:checkr _mt ?? throw "null pointer dereference").flags & (2u32 : go.GoUInt32) : go.GoUInt32) != ((0u32 : go.GoUInt32));
    }
    @:keep
    @:tdfield
    static public function indirectKey( _mt:go.Ref<go._internal.internal.abi.Abi_maptype.MapType>):Bool {
        @:recv var _mt:go.Ref<go._internal.internal.abi.Abi_maptype.MapType> = _mt;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L456"
        return ((@:checkr _mt ?? throw "null pointer dereference").flags & (1u32 : go.GoUInt32) : go.GoUInt32) != ((0u32 : go.GoUInt32));
    }
    @:embedded
    @:embeddededffieldsffun
    public static function uncommon( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> return @:_5 __self__.uncommon();
    @:embedded
    @:embeddededffieldsffun
    public static function structType( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.Ref<go._internal.internal.abi.Abi_structtype.StructType> return @:_5 __self__.structType();
    @:embedded
    @:embeddededffieldsffun
    public static function size( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.GoUIntptr return @:_5 __self__.size();
    @:embedded
    @:embeddededffieldsffun
    public static function pointers( __self__:go._internal.internal.abi.Abi_maptype.MapType):Bool return @:_5 __self__.pointers();
    @:embedded
    @:embeddededffieldsffun
    public static function numMethod( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.GoInt return @:_5 __self__.numMethod();
    @:embedded
    @:embeddededffieldsffun
    public static function mapType( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.Ref<go._internal.internal.abi.Abi_maptype.MapType> return @:_5 __self__.mapType();
    @:embedded
    @:embeddededffieldsffun
    public static function len( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.GoInt return @:_5 __self__.len();
    @:embedded
    @:embeddededffieldsffun
    public static function kind( __self__:go._internal.internal.abi.Abi_maptype.MapType):go._internal.internal.abi.Abi_kind.Kind return @:_5 __self__.kind();
    @:embedded
    @:embeddededffieldsffun
    public static function isDirectIface( __self__:go._internal.internal.abi.Abi_maptype.MapType):Bool return @:_5 __self__.isDirectIface();
    @:embedded
    @:embeddededffieldsffun
    public static function interfaceType( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType> return @:_5 __self__.interfaceType();
    @:embedded
    @:embeddededffieldsffun
    public static function ifaceIndir( __self__:go._internal.internal.abi.Abi_maptype.MapType):Bool return @:_5 __self__.ifaceIndir();
    @:embedded
    @:embeddededffieldsffun
    public static function hasName( __self__:go._internal.internal.abi.Abi_maptype.MapType):Bool return @:_5 __self__.hasName();
    @:embedded
    @:embeddededffieldsffun
    public static function gcSlice( __self__:go._internal.internal.abi.Abi_maptype.MapType, _0:go.GoUIntptr, _1:go.GoUIntptr):go.Slice<go.GoUInt8> return @:_5 __self__.gcSlice(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function funcType( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.Ref<go._internal.internal.abi.Abi_functype.FuncType> return @:_5 __self__.funcType();
    @:embedded
    @:embeddededffieldsffun
    public static function fieldAlign( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.GoInt return @:_5 __self__.fieldAlign();
    @:embedded
    @:embeddededffieldsffun
    public static function exportedMethods( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.Slice<go._internal.internal.abi.Abi_method.Method> return @:_5 __self__.exportedMethods();
    @:embedded
    @:embeddededffieldsffun
    public static function common( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:_5 __self__.common();
    @:embedded
    @:embeddededffieldsffun
    public static function chanDir( __self__:go._internal.internal.abi.Abi_maptype.MapType):go._internal.internal.abi.Abi_chandir.ChanDir return @:_5 __self__.chanDir();
    @:embedded
    @:embeddededffieldsffun
    public static function arrayType( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType> return @:_5 __self__.arrayType();
    @:embedded
    @:embeddededffieldsffun
    public static function align( __self__:go._internal.internal.abi.Abi_maptype.MapType):go.GoInt return @:_5 __self__.align();
}
