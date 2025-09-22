package go._internal.crypto.sha256;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.crypto.sha256.Sha256.T_digest_asInterface) class T_digest_static_extension {
    @:keep
    @:tdfield
    static public function _checkSum( _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest>):go.GoArray<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest> = _d;
        var _len = ((@:checkr _d ?? throw "null pointer dereference")._len : go.GoUInt64);
        var _tmp:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(72, 72).__setNumber32__();
        _tmp[(0 : go.GoInt)] = (128 : go.GoUInt8);
        var _t:go.GoUInt64 = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L220"
        if (((_len % (64i64 : go.GoUInt64) : go.GoUInt64) < (56i64 : go.GoUInt64) : Bool)) {
            _t = ((56i64 : go.GoUInt64) - (_len % (64i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        } else {
            _t = ((120i64 : go.GoUInt64) - (_len % (64i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        };
        _len = (_len << ((3i64 : go.GoUInt64)) : go.GoUInt64);
        var _padlen = (_tmp.__slice__(0, (_t + (8i64 : go.GoUInt64) : go.GoUInt64)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L229"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_padlen.__slice__((_t + (0i64 : go.GoUInt64) : go.GoUInt64)) : go.Slice<go.GoUInt8>), _len);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L230"
        _d.write(_padlen);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L232"
        if ((@:checkr _d ?? throw "null pointer dereference")._nx != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L233"
            throw new go.AnyInterface(("d.nx != 0" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _digest:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L238"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L239"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L240"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L241"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((12 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L242"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L243"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((20 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L244"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((24 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L245"
        if (!(@:checkr _d ?? throw "null pointer dereference")._is224) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L246"
            go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((28 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L249"
        return _digest?.__copy__();
    }
    @:keep
    @:tdfield
    static public function sum( _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest>, _in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L204"
        go._internal.crypto.internal.boring.Boring_unreachable.unreachable();
        var _d0 = ((_d : go._internal.crypto.sha256.Sha256_t_digest.T_digest)?.__copy__() : go._internal.crypto.sha256.Sha256_t_digest.T_digest);
        var _hash = _d0._checkSum()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L208"
        if (_d0._is224) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L209"
            return (_in.__append__(...((_hash.__slice__(0, (28 : go.GoInt)) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L211"
        return (_in.__append__(...((_hash.__slice__(0) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function write( _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest> = _d;
        var _nn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L180"
        go._internal.crypto.internal.boring.Boring_unreachable.unreachable();
        _nn = (_p.length);
        (@:checkr _d ?? throw "null pointer dereference")._len = ((@:checkr _d ?? throw "null pointer dereference")._len + ((_nn : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L183"
        if (((@:checkr _d ?? throw "null pointer dereference")._nx > (0 : go.GoInt) : Bool)) {
            var _n = (((@:checkr _d ?? throw "null pointer dereference")._x.__slice__((@:checkr _d ?? throw "null pointer dereference")._nx) : go.Slice<go.GoUInt8>).__copyTo__(_p) : go.GoInt);
            (@:checkr _d ?? throw "null pointer dereference")._nx = ((@:checkr _d ?? throw "null pointer dereference")._nx + (_n) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L186"
            if ((@:checkr _d ?? throw "null pointer dereference")._nx == ((64 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L187"
                go._internal.crypto.sha256.Sha256__block._block(_d, ((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>));
                (@:checkr _d ?? throw "null pointer dereference")._nx = (0 : go.GoInt);
            };
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L192"
        if (((_p.length) >= (64 : go.GoInt) : Bool)) {
            var _n = ((_p.length) & (((63 : go.GoInt) ^ (-1i64 : go.GoInt32) : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L194"
            go._internal.crypto.sha256.Sha256__block._block(_d, (_p.__slice__(0, _n) : go.Slice<go.GoUInt8>));
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L197"
        if (((_p.length) > (0 : go.GoInt) : Bool)) {
            (@:checkr _d ?? throw "null pointer dereference")._nx = ((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_p);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L200"
        return { _0 : _nn, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function blockSize( _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L177"
        return (64 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function size( _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L171"
        if (!(@:checkr _d ?? throw "null pointer dereference")._is224) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L172"
            return (32 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L174"
        return (28 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function reset( _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest>):Void {
        @:recv var _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L123"
        if (!(@:checkr _d ?? throw "null pointer dereference")._is224) {
            (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)] = (1779033703u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)] = (-1150833019u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)] = (1013904242u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)] = (-1521486534u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)] = (1359893119u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)] = (-1694144372u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)] = (528734635u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)] = (1541459225u32 : go.GoUInt32);
        } else {
            (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)] = (-1056596264u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)] = (914150663u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)] = (812702999u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)] = (-150054599u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)] = (-4191439u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)] = (1750603025u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)] = (1694076839u32 : go.GoUInt32);
            (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)] = (-1090891868u32 : go.GoUInt32);
        };
        (@:checkr _d ?? throw "null pointer dereference")._nx = (0 : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._len = (0i64 : go.GoUInt64);
    }
    @:keep
    @:tdfield
    static public function unmarshalBinary( _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest>, _b:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L88"
        if (((((_b.length) < ((go.Go.str("sha", 2) : go.GoString).length) : Bool) || (((@:checkr _d ?? throw "null pointer dereference")._is224 && (((_b.__slice__(0, ((go.Go.str("sha", 2) : go.GoString).length)) : go.Slice<go.GoUInt8>) : go.GoString) != (go.Go.str("sha", 2) : go.GoString)) : Bool)) : Bool) || ((!(@:checkr _d ?? throw "null pointer dereference")._is224 && (((_b.__slice__(0, ((go.Go.str("sha", 3) : go.GoString).length)) : go.Slice<go.GoUInt8>) : go.GoString) != (go.Go.str("sha", 3) : go.GoString)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L89"
            return go._internal.errors.Errors_new_.new_(("crypto/sha256: invalid hash state identifier" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L91"
        if ((_b.length) != ((108 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L92"
            return go._internal.errors.Errors_new_.new_(("crypto/sha256: invalid hash state size" : go.GoString));
        };
        _b = (_b.__slice__(((go.Go.str("sha", 2) : go.GoString).length)) : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = go._internal.crypto.sha256.Sha256__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha256.Sha256__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha256.Sha256__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha256.Sha256__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha256.Sha256__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha256.Sha256__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha256.Sha256__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha256.Sha256__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        _b = (_b.__slice__(((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_b)) : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = go._internal.crypto.sha256.Sha256__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._len = @:tmpset0 __tmp__._1;
        };
        (@:checkr _d ?? throw "null pointer dereference")._nx = (((@:checkr _d ?? throw "null pointer dereference")._len % (64i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L106"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalBinary( _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest> = _d;
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (108 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L68"
        if ((@:checkr _d ?? throw "null pointer dereference")._is224) {
            _b = (_b.__append__(...((go.Go.str("sha", 2) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        } else {
            _b = (_b.__append__(...((go.Go.str("sha", 3) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(5 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(6 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(7 : go.GoInt)]);
        _b = (_b.__append__(...(((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._nx) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b = (_b.__slice__(0, (((_b.length) + ((@:checkr _d ?? throw "null pointer dereference")._x.length) : go.GoInt) - (@:checkr _d ?? throw "null pointer dereference")._nx : go.GoInt)) : go.Slice<go.GoUInt8>);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._len);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L84"
        return { _0 : _b, _1 : (null : go.Error) };
    }
}
