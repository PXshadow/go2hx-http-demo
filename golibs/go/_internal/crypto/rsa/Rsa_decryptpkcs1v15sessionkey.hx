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
function decryptPKCS1v15SessionKey(_random:go._internal.io.Io_reader.Reader, _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _ciphertext:go.Slice<go.GoUInt8>, _key:go.Slice<go.GoUInt8>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L154"
        {
            var _err = (go._internal.crypto.rsa.Rsa__checkpub._checkPub((go.Go.setRef((@:checkr _priv ?? throw "null pointer dereference").publicKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>)) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L155"
                return _err;
            };
        };
        var _k = (_priv.size() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L158"
        if (((_k - ((((_key.length) + (3 : go.GoInt) : go.GoInt) + (8 : go.GoInt) : go.GoInt)) : go.GoInt) < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L159"
            return go._internal.crypto.rsa.Rsa_errdecryption.errDecryption;
        };
        var __tmp__ = go._internal.crypto.rsa.Rsa__decryptpkcs1v15._decryptPKCS1v15(_priv, _ciphertext), _valid:go.GoInt = __tmp__._0, _em:go.Slice<go.GoUInt8> = __tmp__._1, _index:go.GoInt = __tmp__._2, _err:go.Error = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L163"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L164"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L167"
        if ((_em.length) != (_k)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L170"
            return go._internal.crypto.rsa.Rsa_errdecryption.errDecryption;
        };
        _valid = (_valid & (go._internal.crypto.subtle.Subtle_constanttimeeq.constantTimeEq((((_em.length) - _index : go.GoInt) : go.GoInt32), (_key.length : go.GoInt32))) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L174"
        go._internal.crypto.subtle.Subtle_constanttimecopy.constantTimeCopy(_valid, _key, (_em.__slice__(((_em.length) - (_key.length) : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L175"
        return (null : go.Error);
    }
