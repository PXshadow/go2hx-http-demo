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
function verifyPKCS1v15(_pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>, _hash:go._internal.crypto.Crypto_hash.Hash, _hashed:go.Slice<go.GoUInt8>, _sig:go.Slice<go.GoUInt8>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L325"
        if (false) {
            var __tmp__ = go._internal.crypto.rsa.Rsa__boringpublickey._boringPublicKey(_pub), _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L327"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L328"
                return _err;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L330"
            {
                var _err = (go._internal.crypto.internal.boring.Boring_verifyrsapkcs1v15.verifyRSAPKCS1v15(_bkey, _hash, _hashed, _sig) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L331"
                    return go._internal.crypto.rsa.Rsa_errverification.errVerification;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L333"
            return (null : go.Error);
        };
        var __tmp__ = go._internal.crypto.rsa.Rsa__pkcs1v15hashinfo._pkcs1v15HashInfo(_hash, (_hashed.length)), _hashLen:go.GoInt = __tmp__._0, _prefix:go.Slice<go.GoUInt8> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L337"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L338"
            return _err;
        };
        var _tLen = ((_prefix.length) + _hashLen : go.GoInt);
        var _k = (_pub.size() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L343"
        if ((_k < (_tLen + (11 : go.GoInt) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L344"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L350"
        if (_k != ((_sig.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L351"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        var __tmp__ = go._internal.crypto.rsa.Rsa__encrypt._encrypt(_pub, _sig), _em:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L355"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L356"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        var _ok = (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_em[(0 : go.GoInt)], (0 : go.GoUInt8)) : go.GoInt);
        _ok = (_ok & (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_em[(1 : go.GoInt)], (1 : go.GoUInt8))) : go.GoInt);
        _ok = (_ok & (go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare((_em.__slice__((_k - _hashLen : go.GoInt), _k) : go.Slice<go.GoUInt8>), _hashed)) : go.GoInt);
        _ok = (_ok & (go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare((_em.__slice__((_k - _tLen : go.GoInt), (_k - _hashLen : go.GoInt)) : go.Slice<go.GoUInt8>), _prefix)) : go.GoInt);
        _ok = (_ok & (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_em[((_k - _tLen : go.GoInt) - (1 : go.GoInt) : go.GoInt)], (0 : go.GoUInt8))) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L366"
        {
            var _i = (2 : go.GoInt);
            while ((_i < ((_k - _tLen : go.GoInt) - (1 : go.GoInt) : go.GoInt) : Bool)) {
                _ok = (_ok & (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_em[(_i : go.GoInt)], (255 : go.GoUInt8))) : go.GoInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L370"
        if (_ok != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L371"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L374"
        return (null : go.Error);
    }
