package go._internal.crypto.sha512;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
@:keep @:allow(go._internal.crypto.sha512.Sha512.T_digest_asInterface) class T_digest_static_extension {
    @:keep
    @:tdfield
    static public function _checkSum( _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>):go.GoArray<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest> = _d;
        var _len = ((@:checkr _d ?? throw "null pointer dereference")._len : go.GoUInt64);
        var _tmp:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(144, 144).__setNumber32__();
        _tmp[(0 : go.GoInt)] = (128 : go.GoUInt8);
        var _t:go.GoUInt64 = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L308"
        if (((_len % (128i64 : go.GoUInt64) : go.GoUInt64) < (112i64 : go.GoUInt64) : Bool)) {
            _t = ((112i64 : go.GoUInt64) - (_len % (128i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        } else {
            _t = ((240i64 : go.GoUInt64) - (_len % (128i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        };
        _len = (_len << ((3i64 : go.GoUInt64)) : go.GoUInt64);
        var _padlen = (_tmp.__slice__(0, (_t + (16i64 : go.GoUInt64) : go.GoUInt64)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L320"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_padlen.__slice__((_t + (8i64 : go.GoUInt64) : go.GoUInt64)) : go.Slice<go.GoUInt8>), _len);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L321"
        _d.write(_padlen);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L323"
        if ((@:checkr _d ?? throw "null pointer dereference")._nx != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L324"
            throw new go.AnyInterface(("d.nx != 0" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _digest:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(64, 64).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L328"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_digest.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L329"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_digest.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L330"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_digest.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L331"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_digest.__slice__((24 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L332"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_digest.__slice__((32 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L333"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_digest.__slice__((40 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L334"
        if ((@:checkr _d ?? throw "null pointer dereference")._function != ((6u32 : go._internal.crypto.Crypto_hash.Hash))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L335"
            go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_digest.__slice__((48 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)]);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L336"
            go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_digest.__slice__((56 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L339"
        return _digest?.__copy__();
    }
    @:keep
    @:tdfield
    static public function sum( _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>, _in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L283"
        if ((((@:checkr _d ?? throw "null pointer dereference")._function != (14u32 : go._internal.crypto.Crypto_hash.Hash)) && ((@:checkr _d ?? throw "null pointer dereference")._function != (15u32 : go._internal.crypto.Crypto_hash.Hash)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L284"
            go._internal.crypto.internal.boring.Boring_unreachable.unreachable();
        };
        var _d0 = (go.Go.setRef(({} : go._internal.crypto.sha512.Sha512_t_digest.T_digest), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotsha512dotsha512_t_digestdott_digest.__type__godot_internaldotcryptodotsha512dotSha512_t_digestdotT_digest })) : go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>);
        {
            var __tmp__ = (_d : go._internal.crypto.sha512.Sha512_t_digest.T_digest)?.__copy__();
            var x = (_d0 : go._internal.crypto.sha512.Sha512_t_digest.T_digest);
            x._h = __tmp__?._h;
            x._x = __tmp__?._x;
            x._nx = __tmp__?._nx;
            x._len = __tmp__?._len;
            x._function = __tmp__?._function;
        };
        var _hash = _d0._checkSum()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L290"
        {
            final __value__ = (@:checkr _d0 ?? throw "null pointer dereference")._function;
            if (__value__ == ((6u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L292"
                return (_in.__append__(...((_hash.__slice__(0, (48 : go.GoInt)) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            } else if (__value__ == ((14u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L294"
                return (_in.__append__(...((_hash.__slice__(0, (28 : go.GoInt)) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            } else if (__value__ == ((15u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L296"
                return (_in.__append__(...((_hash.__slice__(0, (32 : go.GoInt)) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L298"
                return (_in.__append__(...((_hash.__slice__(0) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            };
        };
    }
    @:keep
    @:tdfield
    static public function write( _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest> = _d;
        var _nn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L257"
        if ((((@:checkr _d ?? throw "null pointer dereference")._function != (14u32 : go._internal.crypto.Crypto_hash.Hash)) && ((@:checkr _d ?? throw "null pointer dereference")._function != (15u32 : go._internal.crypto.Crypto_hash.Hash)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L258"
            go._internal.crypto.internal.boring.Boring_unreachable.unreachable();
        };
        _nn = (_p.length);
        (@:checkr _d ?? throw "null pointer dereference")._len = ((@:checkr _d ?? throw "null pointer dereference")._len + ((_nn : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L262"
        if (((@:checkr _d ?? throw "null pointer dereference")._nx > (0 : go.GoInt) : Bool)) {
            var _n = (((@:checkr _d ?? throw "null pointer dereference")._x.__slice__((@:checkr _d ?? throw "null pointer dereference")._nx) : go.Slice<go.GoUInt8>).__copyTo__(_p) : go.GoInt);
            (@:checkr _d ?? throw "null pointer dereference")._nx = ((@:checkr _d ?? throw "null pointer dereference")._nx + (_n) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L265"
            if ((@:checkr _d ?? throw "null pointer dereference")._nx == ((128 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L266"
                go._internal.crypto.sha512.Sha512__block._block(_d, ((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>));
                (@:checkr _d ?? throw "null pointer dereference")._nx = (0 : go.GoInt);
            };
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L271"
        if (((_p.length) >= (128 : go.GoInt) : Bool)) {
            var _n = ((_p.length) & (((127 : go.GoInt) ^ (-1i64 : go.GoInt32) : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L273"
            go._internal.crypto.sha512.Sha512__block._block(_d, (_p.__slice__(0, _n) : go.Slice<go.GoUInt8>));
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L276"
        if (((_p.length) > (0 : go.GoInt) : Bool)) {
            (@:checkr _d ?? throw "null pointer dereference")._nx = ((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_p);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L279"
        return { _0 : _nn, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function blockSize( _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L254"
        return (128 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function size( _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L242"
        {
            final __value__ = (@:checkr _d ?? throw "null pointer dereference")._function;
            if (__value__ == ((14u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L244"
                return (28 : go.GoInt);
            } else if (__value__ == ((15u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L246"
                return (32 : go.GoInt);
            } else if (__value__ == ((6u32 : go._internal.crypto.Crypto_hash.Hash))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L248"
                return (48 : go.GoInt);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L250"
                return (64 : go.GoInt);
            };
        };
    }
    @:keep
    @:tdfield
    static public function unmarshalBinary( _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>, _b:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L171"
        if (((_b.length) < ((("sha\x07" : go.GoString) : go.GoString).length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L172"
            return go._internal.errors.Errors_new_.new_(("crypto/sha512: invalid hash state identifier" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L174"
        if ((((@:checkr _d ?? throw "null pointer dereference")._function == (6u32 : go._internal.crypto.Crypto_hash.Hash)) && (((_b.__slice__(0, ((go.Go.str("sha", 4) : go.GoString).length)) : go.Slice<go.GoUInt8>) : go.GoString) == (go.Go.str("sha", 4) : go.GoString)) : Bool)) {} else if ((((@:checkr _d ?? throw "null pointer dereference")._function == (14u32 : go._internal.crypto.Crypto_hash.Hash)) && (((_b.__slice__(0, ((go.Go.str("sha", 5) : go.GoString).length)) : go.Slice<go.GoUInt8>) : go.GoString) == (go.Go.str("sha", 5) : go.GoString)) : Bool)) {} else if ((((@:checkr _d ?? throw "null pointer dereference")._function == (15u32 : go._internal.crypto.Crypto_hash.Hash)) && (((_b.__slice__(0, ((go.Go.str("sha", 6) : go.GoString).length)) : go.Slice<go.GoUInt8>) : go.GoString) == (go.Go.str("sha", 6) : go.GoString)) : Bool)) {} else if ((((@:checkr _d ?? throw "null pointer dereference")._function == (7u32 : go._internal.crypto.Crypto_hash.Hash)) && (((_b.__slice__(0, ((("sha\x07" : go.GoString) : go.GoString).length)) : go.Slice<go.GoUInt8>) : go.GoString) == ("sha\x07" : go.GoString)) : Bool)) {} else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L180"
            return go._internal.errors.Errors_new_.new_(("crypto/sha512: invalid hash state identifier" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L182"
        if ((_b.length) != ((204 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L183"
            return go._internal.errors.Errors_new_.new_(("crypto/sha512: invalid hash state size" : go.GoString));
        };
        _b = (_b.__slice__(((("sha\x07" : go.GoString) : go.GoString).length)) : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = go._internal.crypto.sha512.Sha512__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha512.Sha512__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha512.Sha512__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha512.Sha512__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha512.Sha512__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha512.Sha512__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha512.Sha512__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha512.Sha512__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        _b = (_b.__slice__(((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_b)) : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = go._internal.crypto.sha512.Sha512__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._len = @:tmpset0 __tmp__._1;
        };
        (@:checkr _d ?? throw "null pointer dereference")._nx = (((@:checkr _d ?? throw "null pointer dereference")._len % (128i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L197"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalBinary( _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest> = _d;
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (204 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L144"
        {
            final __value__ = (@:checkr _d ?? throw "null pointer dereference")._function;
            if (__value__ == ((6u32 : go._internal.crypto.Crypto_hash.Hash))) {
                _b = (_b.__append__(...((go.Go.str("sha", 4) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            } else if (__value__ == ((14u32 : go._internal.crypto.Crypto_hash.Hash))) {
                _b = (_b.__append__(...((go.Go.str("sha", 5) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            } else if (__value__ == ((15u32 : go._internal.crypto.Crypto_hash.Hash))) {
                _b = (_b.__append__(...((go.Go.str("sha", 6) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            } else if (__value__ == ((7u32 : go._internal.crypto.Crypto_hash.Hash))) {
                _b = (_b.__append__(...((("sha\x07" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L154"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("crypto/sha512: invalid hash function" : go.GoString)) };
            };
        };
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)]);
        _b = (_b.__append__(...(((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._nx) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b = (_b.__slice__(0, (((_b.length) + ((@:checkr _d ?? throw "null pointer dereference")._x.length) : go.GoInt) - (@:checkr _d ?? throw "null pointer dereference")._nx : go.GoInt)) : go.Slice<go.GoUInt8>);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._len);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L167"
        return { _0 : _b, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function reset( _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>):Void {
        @:recv var _d:go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L92"
        {
            final __value__ = (@:checkr _d ?? throw "null pointer dereference")._function;
            if (__value__ == ((6u32 : go._internal.crypto.Crypto_hash.Hash))) {
                (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)] = (-3766243637369397544i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)] = (7105036623409894663i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)] = (-7973340178411365097i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)] = (1526699215303891257i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)] = (7436329637833083697i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)] = (-8163818279084223215i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)] = (-2662702644619276377i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)] = (5167115440072839076i64 : go.GoUInt64);
            } else if (__value__ == ((14u32 : go._internal.crypto.Crypto_hash.Hash))) {
                (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)] = (-8341449602262348382i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)] = (8350123849800275158i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)] = (2160240930085379202i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)] = (7466358040605728719i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)] = (1111592415079452072i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)] = (8638871050018654530i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)] = (4583966954114332360i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)] = (1230299281376055969i64 : go.GoUInt64);
            } else if (__value__ == ((15u32 : go._internal.crypto.Crypto_hash.Hash))) {
                (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)] = (2463787394917988140i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)] = (-6965556091613846334i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)] = (2563595384472711505i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)] = (-7622211418569250115i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)] = (-7626776825740460061i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)] = (-4729309413028513390i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)] = (3098927326965381290i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)] = (1060366662362279074i64 : go.GoUInt64);
            } else {
                (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)] = (7640891576956012808i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)] = (-4942790177534073029i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)] = (4354685564936845355i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)] = (-6534734903238641935i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)] = (5840696475078001361i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)] = (-7276294671716946913i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)] = (2270897969802886507i64 : go.GoUInt64);
                (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)] = (6620516959819538809i64 : go.GoUInt64);
            };
        };
        (@:checkr _d ?? throw "null pointer dereference")._nx = (0 : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._len = (0i64 : go.GoUInt64);
    }
}
