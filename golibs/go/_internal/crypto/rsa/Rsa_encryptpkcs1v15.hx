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
function encryptPKCS1v15(_random:go._internal.io.Io_reader.Reader, _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>, _msg:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L42"
        go._internal.crypto.internal.randutil.Randutil_maybereadbyte.maybeReadByte(_random);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L44"
        {
            var _err = (go._internal.crypto.rsa.Rsa__checkpub._checkPub(_pub) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L45"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
        };
        var _k = (_pub.size() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L48"
        if (((_msg.length) > (_k - (11 : go.GoInt) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L49"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errmessagetoolong.errMessageTooLong };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L52"
        if ((false && (({
            final __t__ = _random;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == new go.AnyInterface(go.Go.asInterface((0 : go._internal.crypto.internal.boring.Boring_t_randreader.T_randReader), _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotboringdotboring_t_randreaderdott_randreader.__type__godot_internaldotcryptodotinternaldotboringdotBoring_t_randreaderdotT_randReader), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotboringdotboring_t_randreaderdott_randreader.__type__godot_internaldotcryptodotinternaldotboringdotBoring_t_randreaderdotT_randReader))) : Bool)) {
            var __tmp__ = go._internal.crypto.rsa.Rsa__boringpublickey._boringPublicKey(_pub), _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L54"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L55"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L57"
            return go._internal.crypto.internal.boring.Boring_encryptrsapkcs1.encryptRSAPKCS1(_bkey, _msg);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L59"
        go._internal.crypto.internal.boring.Boring_unreachableexcepttests.unreachableExceptTests();
        var _em = (new go.Slice<go.GoUInt8>((_k : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        _em[(1 : go.GoInt)] = (2 : go.GoUInt8);
        var __tv0 = (_em.__slice__((2 : go.GoInt), (((_em.length) - (_msg.length) : go.GoInt) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>), __tv1 = (_em.__slice__(((_em.length) - (_msg.length) : go.GoInt)) : go.Slice<go.GoUInt8>);
var _mm = __tv1, _ps = __tv0;
        var _err = (go._internal.crypto.rsa.Rsa__nonzerorandombytes._nonZeroRandomBytes(_ps, _random) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L66"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L67"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        _em[(((_em.length) - (_msg.length) : go.GoInt) - (1 : go.GoInt) : go.GoInt)] = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L70"
        _mm.__copyTo__(_msg);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L72"
        if (false) {
            var _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA> = (null : go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA>);
            {
                var __tmp__ = go._internal.crypto.rsa.Rsa__boringpublickey._boringPublicKey(_pub);
                _bkey = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L75"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L76"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L78"
            return go._internal.crypto.internal.boring.Boring_encryptrsanopadding.encryptRSANoPadding(_bkey, _em);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L81"
        return go._internal.crypto.rsa.Rsa__encrypt._encrypt(_pub, _em);
    }
