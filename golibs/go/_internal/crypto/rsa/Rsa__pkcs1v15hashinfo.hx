package go._internal.crypto.rsa;
import go._internal.errors.Errors;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.crypto.internal.boring.bbig.Bbig;
import go._internal.crypto.internal.bigmod.Bigmod;
import go._internal.math.Math;
import go._internal.crypto.rand.Rand;
function _pkcs1v15HashInfo(_hash:go._internal.crypto.Crypto_hash.Hash, _inLen:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } {
        var _hashLen = (0 : go.GoInt), _prefix = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L380"
        if (_hash == ((0u32 : go._internal.crypto.Crypto_hash.Hash))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L381"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : _inLen, _1 : (null : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
                _hashLen = __tmp__._0;
                _prefix = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        _hashLen = _hash.size();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L385"
        if (_inLen != (_hashLen)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L386"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Slice<go.GoUInt8>), _2 : go._internal.errors.Errors_new_.new_(("crypto/rsa: input must be hashed message" : go.GoString)) };
                _hashLen = __tmp__._0;
                _prefix = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var __tmp__ = (go._internal.crypto.rsa.Rsa__hashprefixes._hashPrefixes != null && go._internal.crypto.rsa.Rsa__hashprefixes._hashPrefixes.__exists__(_hash) ? { _0 : go._internal.crypto.rsa.Rsa__hashprefixes._hashPrefixes[_hash], _1 : true } : { _0 : (null : go.Slice<go.GoUInt8>), _1 : false }), _prefix:go.Slice<go.GoUInt8> = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L389"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L390"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Slice<go.GoUInt8>), _2 : go._internal.errors.Errors_new_.new_(("crypto/rsa: unsupported hash function" : go.GoString)) };
                _hashLen = __tmp__._0;
                _prefix = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L392"
        return { _0 : _hashLen, _1 : _prefix, _2 : _err };
    }
