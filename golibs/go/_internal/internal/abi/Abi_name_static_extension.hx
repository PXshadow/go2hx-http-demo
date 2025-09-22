package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.internal.abi.Abi.Name_asInterface) class Name_static_extension {
    @:keep
    @:tdfield
    static public function tag( _n:go._internal.internal.abi.Abi_name.Name):go.GoString {
        @:recv var _n:go._internal.internal.abi.Abi_name.Name = _n?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L668"
        if (!_n.hasTag()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L669"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var __tmp__ = _n.readVarint((1 : go.GoInt)), _i:go.GoInt = __tmp__._0, _l:go.GoInt = __tmp__._1;
        var __tmp__ = _n.readVarint((((1 : go.GoInt) + _i : go.GoInt) + _l : go.GoInt)), _i2:go.GoInt = __tmp__._0, _l2:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L673"
        return go._internal.internal.abi.Abi__unsafestringfor._unsafeStringFor(_n.dataChecked(((((1 : go.GoInt) + _i : go.GoInt) + _l : go.GoInt) + _i2 : go.GoInt), ("non-empty string" : go.GoString)), _l2)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function name( _n:go._internal.internal.abi.Abi_name.Name):go.GoString {
        @:recv var _n:go._internal.internal.abi.Abi_name.Name = _n?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L659"
        if (_n.bytes == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L660"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var __tmp__ = _n.readVarint((1 : go.GoInt)), _i:go.GoInt = __tmp__._0, _l:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L663"
        return go._internal.internal.abi.Abi__unsafestringfor._unsafeStringFor(_n.dataChecked(((1 : go.GoInt) + _i : go.GoInt), ("non-empty string" : go.GoString)), _l)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function isBlank( _n:go._internal.internal.abi.Abi_name.Name):Bool {
        @:recv var _n:go._internal.internal.abi.Abi_name.Name = _n?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L635"
        if (_n.bytes == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L636"
            return false;
        };
        var __tmp__ = _n.readVarint((1 : go.GoInt)), __0:go.GoInt = __tmp__._0, _l:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L639"
        return ((_l == (1 : go.GoInt)) && (_n.data((2 : go.GoInt)).value == (95 : go.GoUInt8)) : Bool);
    }
    @:keep
    @:tdfield
    static public function readVarint( _n:go._internal.internal.abi.Abi_name.Name, _off:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; } {
        @:recv var _n:go._internal.internal.abi.Abi_name.Name = _n?.__copy__();
        var _v = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L624"
        {
            var _i = (0 : go.GoInt);
            while (true) {
                var _x = (_n.dataChecked((_off + _i : go.GoInt), ("read varint" : go.GoString)).value : go.GoUInt8);
_v = (_v + ((((_x & (127 : go.GoUInt8) : go.GoUInt8) : go.GoInt) << (((7 : go.GoInt) * _i : go.GoInt)) : go.GoInt)) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L627"
                if ((_x & (128 : go.GoUInt8) : go.GoUInt8) == ((0 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L628"
                    return { _0 : (_i + (1 : go.GoInt) : go.GoInt), _1 : _v };
                };
                _i++;
            };
        };
    }
    @:keep
    @:tdfield
    static public function isEmbedded( _n:go._internal.internal.abi.Abi_name.Name):Bool {
        @:recv var _n:go._internal.internal.abi.Abi_name.Name = _n?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L617"
        return ((_n.bytes.value) & (8 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function hasTag( _n:go._internal.internal.abi.Abi_name.Name):Bool {
        @:recv var _n:go._internal.internal.abi.Abi_name.Name = _n?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L612"
        return ((_n.bytes.value) & (2 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function isExported( _n:go._internal.internal.abi.Abi_name.Name):Bool {
        @:recv var _n:go._internal.internal.abi.Abi_name.Name = _n?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L607"
        return ((_n.bytes.value) & (1 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function data( _n:go._internal.internal.abi.Abi_name.Name, _off:go.GoInt):go.Pointer<go.GoUInt8> {
        @:recv var _n:go._internal.internal.abi.Abi_name.Name = _n?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L602"
        return (go._internal.internal.abi.Abi__addchecked._addChecked((new go.AnyInterface(_n.bytes, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer), (new go.GoUIntptr(_off) : go.GoUIntptr), ("the runtime doesn\'t need to give you a reason" : go.GoString)).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Pointer<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function dataChecked( _n:go._internal.internal.abi.Abi_name.Name, _off:go.GoInt, _whySafe:go.GoString):go.Pointer<go.GoUInt8> {
        @:recv var _n:go._internal.internal.abi.Abi_name.Name = _n?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L596"
        return (go._internal.internal.abi.Abi__addchecked._addChecked((new go.AnyInterface(_n.bytes, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer), (new go.GoUIntptr(_off) : go.GoUIntptr), _whySafe?.__copy__()).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Pointer<go.GoUInt8>);
    }
}
