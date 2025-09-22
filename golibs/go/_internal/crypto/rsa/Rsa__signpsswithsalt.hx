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
function _signPSSWithSalt(_priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _hash:go._internal.crypto.Crypto_hash.Hash, _hashed:go.Slice<go.GoUInt8>, _salt:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _emBits = ((@:checkr _priv ?? throw "null pointer dereference").publicKey.n.bitLen() - (1 : go.GoInt) : go.GoInt);
        var __tmp__ = go._internal.crypto.rsa.Rsa__emsapssencode._emsaPSSEncode(_hashed, _emBits, _salt, _hash.new_()), _em:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L213"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L214"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L217"
        if (false) {
            var __tmp__ = go._internal.crypto.rsa.Rsa__boringprivatekey._boringPrivateKey(_priv), _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L219"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L220"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            var __tmp__ = go._internal.crypto.internal.boring.Boring_decryptrsanopadding.decryptRSANoPadding(_bkey, _em), _s:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L225"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L226"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L228"
            return { _0 : _s, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L238"
        {
            var __tv0 = (_em.length : go.GoInt), __tv1 = (_priv.size() : go.GoInt);
var _k = __tv1, _emLen = __tv0;
            if ((_emLen < _k : Bool)) {
                var _emNew = (new go.Slice<go.GoUInt8>((_k : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L240"
                (_emNew.__slice__((_k - _emLen : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_em);
                _em = _emNew;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L244"
        return go._internal.crypto.rsa.Rsa__decrypt._decrypt(_priv, _em, true);
    }
