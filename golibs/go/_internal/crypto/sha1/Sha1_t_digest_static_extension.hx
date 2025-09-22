package go._internal.crypto.sha1;
import go._internal.crypto.Crypto;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.crypto.sha1.Sha1.T_digest_asInterface) class T_digest_static_extension {
    @:keep
    @:tdfield
    static public function _constSum( _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest>):go.GoArray<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest> = _d;
        var _length:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(8, 8).__setNumber32__();
        var _l = ((@:checkr _d ?? throw "null pointer dereference")._len << (3i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L197"
        {
            var _i = ((0u32 : go.GoUInt) : go.GoUInt);
            while ((_i < (8u32 : go.GoUInt) : Bool)) {
                _length[(_i : go.GoInt)] = ((_l >> (((56u32 : go.GoUInt) - ((8u32 : go.GoUInt) * _i : go.GoUInt) : go.GoUInt)) : go.GoUInt64) : go.GoUInt8);
                _i++;
            };
        };
        var _nx = ((@:checkr _d ?? throw "null pointer dereference")._nx : go.GoUInt8);
        var _t = (_nx - (56 : go.GoUInt8) : go.GoUInt8);
        var _mask1b = (((_t : go.GoInt8) >> (7i64 : go.GoUInt64) : go.GoInt8) : go.GoUInt8);
        var _separator = ((128 : go.GoUInt8) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L206"
        {
            var _i = ((0 : go.GoUInt8) : go.GoUInt8);
            while ((_i < (64 : go.GoUInt8) : Bool)) {
                var _mask = ((((_i - _nx : go.GoUInt8) : go.GoInt8) >> (7i64 : go.GoUInt64) : go.GoInt8) : go.GoUInt8);
(@:checkr _d ?? throw "null pointer dereference")._x[(_i : go.GoInt)] = ((((-1 ^ _mask) & _separator : go.GoUInt8)) | ((_mask & (@:checkr _d ?? throw "null pointer dereference")._x[(_i : go.GoInt)] : go.GoUInt8)) : go.GoUInt8);
_separator = (_separator & (_mask) : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L215"
                if ((_i >= (56 : go.GoUInt8) : Bool)) {
                    (@:checkr _d ?? throw "null pointer dereference")._x[(_i : go.GoInt)] = ((@:checkr _d ?? throw "null pointer dereference")._x[(_i : go.GoInt)] | ((_mask1b & _length[((_i - (56 : go.GoUInt8) : go.GoUInt8) : go.GoInt)] : go.GoUInt8)) : go.GoUInt8);
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L222"
        go._internal.crypto.sha1.Sha1__block._block(_d, ((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>));
        var _digest:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(20, 20).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L225"
        for (_i => _s in (@:checkr _d ?? throw "null pointer dereference")._h.__copy__()) {
            _digest[(_i * (4 : go.GoInt) : go.GoInt)] = (_mask1b & ((_s >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoUInt8);
            _digest[((_i * (4 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt)] = (_mask1b & ((_s >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoUInt8);
            _digest[((_i * (4 : go.GoInt) : go.GoInt) + (2 : go.GoInt) : go.GoInt)] = (_mask1b & ((_s >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoUInt8);
            _digest[((_i * (4 : go.GoInt) : go.GoInt) + (3 : go.GoInt) : go.GoInt)] = (_mask1b & (_s : go.GoUInt8) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L232"
        {
            var _i = ((0 : go.GoUInt8) : go.GoUInt8);
            while ((_i < (64 : go.GoUInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L234"
                if ((_i < (56 : go.GoUInt8) : Bool)) {
                    (@:checkr _d ?? throw "null pointer dereference")._x[(_i : go.GoInt)] = _separator;
                    _separator = (0 : go.GoUInt8);
                } else {
                    (@:checkr _d ?? throw "null pointer dereference")._x[(_i : go.GoInt)] = _length[((_i - (56 : go.GoUInt8) : go.GoUInt8) : go.GoInt)];
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L243"
        go._internal.crypto.sha1.Sha1__block._block(_d, ((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L245"
        for (_i => _s in (@:checkr _d ?? throw "null pointer dereference")._h.__copy__()) {
            _digest[(_i * (4 : go.GoInt) : go.GoInt)] = (_digest[(_i * (4 : go.GoInt) : go.GoInt)] | (((-1 ^ _mask1b) & ((_s >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8);
            _digest[((_i * (4 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt)] = (_digest[((_i * (4 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt)] | (((-1 ^ _mask1b) & ((_s >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8);
            _digest[((_i * (4 : go.GoInt) : go.GoInt) + (2 : go.GoInt) : go.GoInt)] = (_digest[((_i * (4 : go.GoInt) : go.GoInt) + (2 : go.GoInt) : go.GoInt)] | (((-1 ^ _mask1b) & ((_s >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8);
            _digest[((_i * (4 : go.GoInt) : go.GoInt) + (3 : go.GoInt) : go.GoInt)] = (_digest[((_i * (4 : go.GoInt) : go.GoInt) + (3 : go.GoInt) : go.GoInt)] | (((-1 ^ _mask1b) & (_s : go.GoUInt8) : go.GoUInt8)) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L252"
        return _digest?.__copy__();
    }
    @:keep
    @:tdfield
    static public function constantTimeSum( _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest>, _in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest> = _d;
        var _d0 = ((_d : go._internal.crypto.sha1.Sha1_t_digest.T_digest)?.__copy__() : go._internal.crypto.sha1.Sha1_t_digest.T_digest);
        var _hash = _d0._constSum()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L191"
        return (_in.__append__(...((_hash.__slice__(0) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _checkSum( _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest>):go.GoArray<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest> = _d;
        var _len = ((@:checkr _d ?? throw "null pointer dereference")._len : go.GoUInt64);
        var _tmp:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(72, 72).__setNumber32__();
        _tmp[(0 : go.GoInt)] = (128 : go.GoUInt8);
        var _t:go.GoUInt64 = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L160"
        if (((_len % (64i64 : go.GoUInt64) : go.GoUInt64) < (56i64 : go.GoUInt64) : Bool)) {
            _t = ((56i64 : go.GoUInt64) - (_len % (64i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        } else {
            _t = ((120i64 : go.GoUInt64) - (_len % (64i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        };
        _len = (_len << ((3i64 : go.GoUInt64)) : go.GoUInt64);
        var _padlen = (_tmp.__slice__(0, (_t + (8i64 : go.GoUInt64) : go.GoUInt64)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L169"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_padlen.__slice__(_t) : go.Slice<go.GoUInt8>), _len);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L170"
        _d.write(_padlen);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L172"
        if ((@:checkr _d ?? throw "null pointer dereference")._nx != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L173"
            throw new go.AnyInterface(("d.nx != 0" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _digest:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(20, 20).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L178"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L179"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L180"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L181"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((12 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L182"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_digest.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L184"
        return _digest?.__copy__();
    }
    @:keep
    @:tdfield
    static public function sum( _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest>, _in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L147"
        go._internal.crypto.sha1.Sha1__boringunreachable._boringUnreachable();
        var _d0 = ((_d : go._internal.crypto.sha1.Sha1_t_digest.T_digest)?.__copy__() : go._internal.crypto.sha1.Sha1_t_digest.T_digest);
        var _hash = _d0._checkSum()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L151"
        return (_in.__append__(...((_hash.__slice__(0) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function write( _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest> = _d;
        var _nn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L123"
        go._internal.crypto.sha1.Sha1__boringunreachable._boringUnreachable();
        _nn = (_p.length);
        (@:checkr _d ?? throw "null pointer dereference")._len = ((@:checkr _d ?? throw "null pointer dereference")._len + ((_nn : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L126"
        if (((@:checkr _d ?? throw "null pointer dereference")._nx > (0 : go.GoInt) : Bool)) {
            var _n = (((@:checkr _d ?? throw "null pointer dereference")._x.__slice__((@:checkr _d ?? throw "null pointer dereference")._nx) : go.Slice<go.GoUInt8>).__copyTo__(_p) : go.GoInt);
            (@:checkr _d ?? throw "null pointer dereference")._nx = ((@:checkr _d ?? throw "null pointer dereference")._nx + (_n) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L129"
            if ((@:checkr _d ?? throw "null pointer dereference")._nx == ((64 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L130"
                go._internal.crypto.sha1.Sha1__block._block(_d, ((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>));
                (@:checkr _d ?? throw "null pointer dereference")._nx = (0 : go.GoInt);
            };
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L135"
        if (((_p.length) >= (64 : go.GoInt) : Bool)) {
            var _n = ((_p.length) & (((63 : go.GoInt) ^ (-1i64 : go.GoInt32) : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L137"
            go._internal.crypto.sha1.Sha1__block._block(_d, (_p.__slice__(0, _n) : go.Slice<go.GoUInt8>));
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L140"
        if (((_p.length) > (0 : go.GoInt) : Bool)) {
            (@:checkr _d ?? throw "null pointer dereference")._nx = ((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_p);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L143"
        return { _0 : _nn, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function blockSize( _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L120"
        return (64 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function size( _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest>):go.GoInt {
        @:recv var _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L118"
        return (20 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function reset( _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest>):Void {
        @:recv var _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest> = _d;
        (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)] = (1732584193u32 : go.GoUInt32);
        (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)] = (-271733879u32 : go.GoUInt32);
        (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)] = (-1732584194u32 : go.GoUInt32);
        (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)] = (271733878u32 : go.GoUInt32);
        (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)] = (-1009589776u32 : go.GoUInt32);
        (@:checkr _d ?? throw "null pointer dereference")._nx = (0 : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._len = (0i64 : go.GoUInt64);
    }
    @:keep
    @:tdfield
    static public function unmarshalBinary( _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest>, _b:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L65"
        if ((((_b.length) < ((go.Go.str("sha", 1) : go.GoString).length) : Bool) || (((_b.__slice__(0, ((go.Go.str("sha", 1) : go.GoString).length)) : go.Slice<go.GoUInt8>) : go.GoString) != (go.Go.str("sha", 1) : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L66"
            return go._internal.errors.Errors_new_.new_(("crypto/sha1: invalid hash state identifier" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L68"
        if ((_b.length) != ((96 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L69"
            return go._internal.errors.Errors_new_.new_(("crypto/sha1: invalid hash state size" : go.GoString));
        };
        _b = (_b.__slice__(((go.Go.str("sha", 1) : go.GoString).length)) : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = go._internal.crypto.sha1.Sha1__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha1.Sha1__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha1.Sha1__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha1.Sha1__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.crypto.sha1.Sha1__consumeuint32._consumeUint32(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        _b = (_b.__slice__(((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_b)) : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = go._internal.crypto.sha1.Sha1__consumeuint64._consumeUint64(_b);
            _b = @:tmpset0 __tmp__._0;
            (@:checkr _d ?? throw "null pointer dereference")._len = @:tmpset0 __tmp__._1;
        };
        (@:checkr _d ?? throw "null pointer dereference")._nx = (((@:checkr _d ?? throw "null pointer dereference")._len % (64i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L80"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalBinary( _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.crypto.sha1.Sha1_t_digest.T_digest> = _d;
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (96 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _b = (_b.__append__(...((go.Go.str("sha", 1) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(0 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(1 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(2 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(3 : go.GoInt)]);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint32(_b, (@:checkr _d ?? throw "null pointer dereference")._h[(4 : go.GoInt)]);
        _b = (_b.__append__(...(((@:checkr _d ?? throw "null pointer dereference")._x.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._nx) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b = (_b.__slice__(0, (((_b.length) + ((@:checkr _d ?? throw "null pointer dereference")._x.length) : go.GoInt) - (@:checkr _d ?? throw "null pointer dereference")._nx : go.GoInt)) : go.Slice<go.GoUInt8>);
        _b = go._internal.encoding.binary.Binary_bigendian.bigEndian.appendUint64(_b, (@:checkr _d ?? throw "null pointer dereference")._len);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha1/sha1.go#L61"
        return { _0 : _b, _1 : (null : go.Error) };
    }
}
