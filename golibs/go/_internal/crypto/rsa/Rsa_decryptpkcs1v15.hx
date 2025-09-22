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
function decryptPKCS1v15(_random:go._internal.io.Io_reader.Reader, _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _ciphertext:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L93"
        {
            var _err = (go._internal.crypto.rsa.Rsa__checkpub._checkPub((go.Go.setRef((@:checkr _priv ?? throw "null pointer dereference").publicKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>)) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L94"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L97"
        if (false) {
            var __tmp__ = go._internal.crypto.rsa.Rsa__boringprivatekey._boringPrivateKey(_priv), _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L99"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L100"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            var __tmp__ = go._internal.crypto.internal.boring.Boring_decryptrsapkcs1.decryptRSAPKCS1(_bkey, _ciphertext), _out:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L103"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L104"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errdecryption.errDecryption };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L106"
            return { _0 : _out, _1 : (null : go.Error) };
        };
        var __tmp__ = go._internal.crypto.rsa.Rsa__decryptpkcs1v15._decryptPKCS1v15(_priv, _ciphertext), _valid:go.GoInt = __tmp__._0, _out:go.Slice<go.GoUInt8> = __tmp__._1, _index:go.GoInt = __tmp__._2, _err:go.Error = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L110"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L111"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L113"
        if (_valid == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L114"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errdecryption.errDecryption };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L116"
        return { _0 : (_out.__slice__(_index) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
