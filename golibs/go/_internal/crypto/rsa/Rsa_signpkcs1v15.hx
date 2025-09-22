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
function signPKCS1v15(_random:go._internal.io.Io_reader.Reader, _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _hash:go._internal.crypto.Crypto_hash.Hash, _hashed:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var __tmp__ = go._internal.crypto.rsa.Rsa__pkcs1v15hashinfo._pkcs1v15HashInfo(_hash, (_hashed.length)), _hashLen:go.GoInt = __tmp__._0, _prefix:go.Slice<go.GoUInt8> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L289"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L290"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var _tLen = ((_prefix.length) + _hashLen : go.GoInt);
        var _k = (_priv.size() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L295"
        if ((_k < (_tLen + (11 : go.GoInt) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L296"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errmessagetoolong.errMessageTooLong };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L299"
        if (false) {
            var __tmp__ = go._internal.crypto.rsa.Rsa__boringprivatekey._boringPrivateKey(_priv), _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L301"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L302"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L304"
            return go._internal.crypto.internal.boring.Boring_signrsapkcs1v15.signRSAPKCS1v15(_bkey, _hash, _hashed);
        };
        var _em = (new go.Slice<go.GoUInt8>((_k : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        _em[(1 : go.GoInt)] = (1 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L310"
        {
            var _i = (2 : go.GoInt);
            while ((_i < ((_k - _tLen : go.GoInt) - (1 : go.GoInt) : go.GoInt) : Bool)) {
                _em[(_i : go.GoInt)] = (255 : go.GoUInt8);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L313"
        (_em.__slice__((_k - _tLen : go.GoInt), (_k - _hashLen : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_prefix);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L314"
        (_em.__slice__((_k - _hashLen : go.GoInt), _k) : go.Slice<go.GoUInt8>).__copyTo__(_hashed);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L316"
        return go._internal.crypto.rsa.Rsa__decrypt._decrypt(_priv, _em, true);
    }
