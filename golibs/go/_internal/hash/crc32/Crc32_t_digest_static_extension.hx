package go._internal.hash.crc32;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.hash.crc32.Crc32.T_digest_asInterface) class T_digest_static_extension {
    @:keep
    @:tdfield
    static public function sum( _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest>, _in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest> = _d;
        var _s = (_d.sum32() : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L241"
        return (_in.__append__(((_s >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_s >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_s >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), (_s : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function sum32( _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest>):go.GoUInt32 {
        @:recv var _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L237"
        return (@:checkr _d ?? throw "null pointer dereference")._crc;
    }
    @:keep
    @:tdfield
    static public function write( _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest> = _d;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        (@:checkr _d ?? throw "null pointer dereference")._crc = go._internal.hash.crc32.Crc32__update._update((@:checkr _d ?? throw "null pointer dereference")._crc, (@:checkr _d ?? throw "null pointer dereference")._tab, _p, false);
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L234"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_p.length), _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function unmarshalBinary( _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest>, _b:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L181"
        if ((((_b.length) < ((go.Go.str("crc", 1) : go.GoString).length) : Bool) || (((_b.__slice__(0, ((go.Go.str("crc", 1) : go.GoString).length)) : go.Slice<go.GoUInt8>) : go.GoString) != (go.Go.str("crc", 1) : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L182"
            return go._internal.errors.Errors_new_.new_(("hash/crc32: invalid hash state identifier" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L184"
        if ((_b.length) != ((12 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L185"
            return go._internal.errors.Errors_new_.new_(("hash/crc32: invalid hash state size" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L187"
        if (go._internal.hash.crc32.Crc32__tablesum._tableSum((@:checkr _d ?? throw "null pointer dereference")._tab) != (go._internal.hash.crc32.Crc32__readuint32._readUint32((_b.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>)))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L188"
            return go._internal.errors.Errors_new_.new_(("hash/crc32: tables do not match" : go.GoString));
        };
        (@:checkr _d ?? throw "null pointer dereference")._crc = go._internal.hash.crc32.Crc32__readuint32._readUint32((_b.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L191"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalBinary( _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest> = _d;
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (12 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _b = (_b.__append__(...((go.Go.str("crc", 1) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b = go._internal.hash.crc32.Crc32__appenduint32._appendUint32(_b, go._internal.hash.crc32.Crc32__tablesum._tableSum((@:checkr _d ?? throw "null pointer dereference")._tab));
        _b = go._internal.hash.crc32.Crc32__appenduint32._appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._crc);
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L177"
        return { _0 : _b, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function reset( _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest>):Void {
        @:recv var _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest> = _d;
        (@:checkr _d ?? throw "null pointer dereference")._crc = (0u32 : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function blockSize( _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L163"
        return (1 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function size( _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.hash.crc32.Crc32_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L161"
        return (4 : go.GoInt);
    }
}
