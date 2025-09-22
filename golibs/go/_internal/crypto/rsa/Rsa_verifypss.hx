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
function verifyPSS(_pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>, _hash:go._internal.crypto.Crypto_hash.Hash, _digest:go.Slice<go.GoUInt8>, _sig:go.Slice<go.GoUInt8>, _opts:go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L342"
        if (false) {
            var __tmp__ = go._internal.crypto.rsa.Rsa__boringpublickey._boringPublicKey(_pub), _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L344"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L345"
                return _err;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L347"
            {
                var _err = (go._internal.crypto.internal.boring.Boring_verifyrsapss.verifyRSAPSS(_bkey, _hash, _digest, _sig, _opts._saltLength()) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L348"
                    return go._internal.crypto.rsa.Rsa_errverification.errVerification;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L350"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L352"
        if ((_sig.length) != (_pub.size())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L353"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L358"
        if ((_opts._saltLength() < (-1 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L359"
            return go._internal.crypto.rsa.Rsa__invalidsaltlenerr._invalidSaltLenErr;
        };
        var _emBits = ((@:checkr _pub ?? throw "null pointer dereference").n.bitLen() - (1 : go.GoInt) : go.GoInt);
        var _emLen = (((_emBits + (7 : go.GoInt) : go.GoInt)) / (8 : go.GoInt) : go.GoInt);
        var __tmp__ = go._internal.crypto.rsa.Rsa__encrypt._encrypt(_pub, _sig), _em:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L365"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L366"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L374"
        while ((((_em.length) > _emLen : Bool) && ((_em.length) > (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L375"
            if (_em[(0 : go.GoInt)] != ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L376"
                return go._internal.crypto.rsa.Rsa_errverification.errVerification;
            };
            _em = (_em.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L381"
        return go._internal.crypto.rsa.Rsa__emsapssverify._emsaPSSVerify(_digest, _em, _emBits, _opts._saltLength(), _hash.new_());
    }
