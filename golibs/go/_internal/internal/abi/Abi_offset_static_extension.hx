package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.internal.abi.Abi.Offset_asInterface) class Offset_static_extension {
    @:keep
    @:tdfield
    static public function plusUncommon( _o:go._internal.internal.abi.Abi_offset.Offset):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        _o._off = (_o._off + (go._internal.internal.abi.Abi_uncommonsize.uncommonSize()) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L161"
        return _o?.__copy__();
    }
    @:keep
    @:tdfield
    static public function offset( _o:go._internal.internal.abi.Abi_offset.Offset):go.GoUInt64 {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L156"
        return _o.align(_o._align)._off;
    }
    @:keep
    @:tdfield
    static public function interface_( _o:go._internal.internal.abi.Abi_offset.Offset):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        _o = _o._align_(_o._sliceAlign)?.__copy__();
        _o._off = (_o._off + (((2i64 : go.GoUInt64) * (_o._ptrSize : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L150"
        return _o?.__copy__();
    }
    @:keep
    @:tdfield
    static public function string( _o:go._internal.internal.abi.Abi_offset.Offset):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        _o = _o._align_(_o._sliceAlign)?.__copy__();
        _o._off = (_o._off + (((2i64 : go.GoUInt64) * (_o._ptrSize : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L143"
        return _o?.__copy__();
    }
    @:keep
    @:tdfield
    static public function slice( _o:go._internal.internal.abi.Abi_offset.Offset):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        _o = _o._align_(_o._sliceAlign)?.__copy__();
        _o._off = (_o._off + (((3i64 : go.GoUInt64) * (_o._ptrSize : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L136"
        return _o.align(_o._sliceAlign)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function p( _o:go._internal.internal.abi.Abi_offset.Offset):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L122"
        if (_o._ptrSize == ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L123"
            throw new go.AnyInterface(("This offset has no defined pointer size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L125"
        return _o._plus((_o._ptrSize : go.GoUInt64))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function d64( _o:go._internal.internal.abi.Abi_offset.Offset):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L117"
        return _o._plus((8i64 : go.GoUInt64))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function d32( _o:go._internal.internal.abi.Abi_offset.Offset):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L112"
        return _o._plus((4i64 : go.GoUInt64))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function d16( _o:go._internal.internal.abi.Abi_offset.Offset):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L107"
        return _o._plus((2i64 : go.GoUInt64))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function d8( _o:go._internal.internal.abi.Abi_offset.Offset):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L102"
        return _o._plus((1i64 : go.GoUInt64))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _plus( _o:go._internal.internal.abi.Abi_offset.Offset, _x:go.GoUInt64):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        _o = _o._align_((_x : go.GoUInt8))?.__copy__();
        _o._off = (_o._off + (_x) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L97"
        return _o?.__copy__();
    }
    @:keep
    @:tdfield
    static public function align( _o:go._internal.internal.abi.Abi_offset.Offset, _a:go.GoUInt8):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L89"
        go._internal.internal.abi.Abi__assertisapoweroftwo._assertIsAPowerOfTwo(_a);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L90"
        return _o._align_(_a)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _align_( _o:go._internal.internal.abi.Abi_offset.Offset, _a:go.GoUInt8):go._internal.internal.abi.Abi_offset.Offset {
        @:recv var _o:go._internal.internal.abi.Abi_offset.Offset = _o?.__copy__();
        _o._off = ((((_o._off + (_a : go.GoUInt64) : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64)) & (-1 ^ ((_a : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L80"
        if ((_o._align < _a : Bool)) {
            _o._align = _a;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L83"
        return _o?.__copy__();
    }
}
