package go._internal.crypto.md5;
import go._internal.crypto.Crypto;
import go._internal.encoding.binary.Binary;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.crypto.md5.Md5.T_digest_asInterface) class T_digest_static_extension {
    @:keep
    @:tdfield
    static public function _checkSum( _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest>):go.GoArray<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest> = _d;
        var _tmp = (new go.GoArray<go.GoUInt8>(72, 72, ...[(128 : go.GoUInt8)]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__();
        var _pad = ((((55i64 : go.GoUInt64) - (@:checkr _d ?? throw "null pointer dereference")._len : go.GoUInt64)) % (64i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L160"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint64((_tmp.__slice__(((1i64 : go.GoUInt64) + _pad : go.GoUInt64)) : go.Slice<go.GoUInt8>), ((@:checkr _d ?? throw "null pointer dereference")._len << (3i64 : go.GoUInt64) : go.GoUInt64));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L161"
        _d.write((_tmp.__slice__(0, (((1i64 : go.GoUInt64) + _pad : go.GoUInt64) + (8i64 : go.GoUInt64) : go.GoUInt64)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L165"
        if ((@:checkr _d ?? throw "null pointer dereference")._nx != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L166"
            throw new go.AnyInterface(("d.nx != 0" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _digest:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L170"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_digest.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._s[(0 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L171"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_digest.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._s[(1 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L172"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_digest.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._s[(2 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L173"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint32((_digest.__slice__((12 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._s[(3 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L174"
        return _digest?.__copy__();
    }
    @:keep
    @:tdfield
    static public function sum( _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest>, _in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest> = _d;
        var _d0 = ((_d : go._internal.crypto.md5.Md5_t_digest.T_digest)?.__copy__() : go._internal.crypto.md5.Md5_t_digest.T_digest);
        var _hash = _d0._checkSum()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L149"
        return (_in.__append__(...((_hash.__slice__(0) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function write( _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest> = _d;
        var _nn = (0 : go.GoInt), _err = (null : go.Error);
        _nn = (_p.length);
        (@:checkr _d ?? throw "null pointer dereference")._len = ((@:checkr _d ?? throw "null pointer dereference")._len + ((_nn : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L117"
        if (((@:checkr _d ?? throw "null pointer dereference")._nx > (0 : go.GoInt) : Bool)) {
            var _n = (((@:checkr _d ?? throw "null pointer dereference")._x.__slice__((@:checkr _d ?? throw "null pointer dereference")._nx) : go.Slice<go.GoUInt8>).__copyTo__(_p) : go.GoInt);
            (@:checkr _d ?? throw "null pointer dereference")._nx = ((@:checkr _d ?? throw "null pointer dereference")._nx + (_n) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L120"
            if ((@:checkr _d ?? throw "null pointer dereference")._nx == ((64 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L121"
                if (false) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L122"
                    go._internal.crypto.md5.Md5__block._block(_d, ((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L124"
                    go._internal.crypto.md5.Md5__blockgeneric._blockGeneric(_d, ((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>));
                };
                (@:checkr _d ?? throw "null pointer dereference")._nx = (0 : go.GoInt);
            };
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L130"
        if (((_p.length) >= (64 : go.GoInt) : Bool)) {
            var _n = ((_p.length) & (((63 : go.GoInt) ^ (-1i64 : go.GoInt32) : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L132"
            if (false) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L133"
                go._internal.crypto.md5.Md5__block._block(_d, (_p.__slice__(0, _n) : go.Slice<go.GoUInt8>));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L135"
                go._internal.crypto.md5.Md5__blockgeneric._blockGeneric(_d, (_p.__slice__(0, _n) : go.Slice<go.GoUInt8>));
            };
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L139"
        if (((_p.length) > (0 : go.GoInt) : Bool)) {
            (@:checkr _d ?? throw "null pointer dereference")._nx = ((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_p);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L142"
        return { _0 : _nn, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function blockSize( _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L109"
        return (64 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function size( _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L107"
        return (16 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function unmarshalBinary( _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest>, _b:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L73"
        if ((((_b.length) < ((go.Go.str("md5", 1) : go.GoString).length) : Bool) || (((_b.__slice__(0, ((go.Go.str("md5", 1) : go.GoString).length)) : go.Slice<go.GoUInt8>) : go.GoString) != (go.Go.str("md5", 1) : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L74"
            return go._internal.errors.Errors_new_.new_(("crypto/md5: invalid hash state identifier" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L76"
        if ((_b.length) != ((92 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L77"
            return go._internal.errors.Errors_new_.new_(("crypto/md5: invalid hash state size" : go.GoString));
        };
        _b = (_b.__slice__(((go.Go.str("md5", 1) : go.GoString).length)) : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = go._internal.crypto.md5.Md5__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._s[(0 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.md5.Md5__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._s[(1 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.md5.Md5__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._s[(2 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.md5.Md5__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._s[(3 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        _b = (_b.__slice__(((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_b)) : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = go._internal.crypto.md5.Md5__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._len = @:tmpset0 __tmp__._1;
        };
        (@:checkr _d ?? throw "null pointer dereference")._nx = (((@:checkr _d ?? throw "null pointer dereference")._len % (64i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L87"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalBinary( _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest> = _d;
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (92 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _b = (_b.__append__(...((go.Go.str("md5", 1) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._s[(0 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._s[(1 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._s[(2 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._s[(3 : go.GoInt)]);
        _b = (_b.__append__(...(((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._nx) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b = (_b.__slice__(0, (((_b.length) + ((@:checkr _d ?? throw "null pointer dereference")._x.length) : go.GoInt) - (@:checkr _d ?? throw "null pointer dereference")._nx : go.GoInt)) : go.Slice<go.GoUInt8>);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._len);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L69"
        return { _0 : _b, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function reset( _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest>):Void {
        @:recv var _d:go.Ref<go._internal.crypto.md5.Md5_t_digest.T_digest> = _d;
        (@:checkr _d ?? throw "null pointer dereference")._s[(0 : go.GoInt)] = (1732584193u32 : go.GoUInt32);
        (@:checkr _d ?? throw "null pointer dereference")._s[(1 : go.GoInt)] = (-271733879u32 : go.GoUInt32);
        (@:checkr _d ?? throw "null pointer dereference")._s[(2 : go.GoInt)] = (-1732584194u32 : go.GoUInt32);
        (@:checkr _d ?? throw "null pointer dereference")._s[(3 : go.GoInt)] = (271733878u32 : go.GoUInt32);
        (@:checkr _d ?? throw "null pointer dereference")._nx = (0 : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._len = (0i64 : go.GoUInt64);
    }
}
