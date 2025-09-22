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
function signPSS(_rand:go._internal.io.Io_reader.Reader, _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _hash:go._internal.crypto.Crypto_hash.Hash, _digest:go.Slice<go.GoUInt8>, _opts:go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L299"
        if ((false && (({
            final __t__ = _rand;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == new go.AnyInterface(go.Go.asInterface((0 : go._internal.crypto.internal.boring.Boring_t_randreader.T_randReader), _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotboringdotboring_t_randreaderdott_randreader.__type__godot_internaldotcryptodotinternaldotboringdotBoring_t_randreaderdotT_randReader), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotboringdotboring_t_randreaderdott_randreader.__type__godot_internaldotcryptodotinternaldotboringdotBoring_t_randreaderdotT_randReader))) : Bool)) {
            var __tmp__ = go._internal.crypto.rsa.Rsa__boringprivatekey._boringPrivateKey(_priv), _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L301"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L302"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L304"
            return go._internal.crypto.internal.boring.Boring_signrsapss.signRSAPSS(_bkey, _hash, _digest, _opts._saltLength());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L306"
        go._internal.crypto.internal.boring.Boring_unreachableexcepttests.unreachableExceptTests();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L308"
        if ((({
            final value = _opts;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ((@:checkr _opts ?? throw "null pointer dereference").hash != (0u32 : go._internal.crypto.Crypto_hash.Hash)) : Bool)) {
            _hash = (@:checkr _opts ?? throw "null pointer dereference").hash;
        };
        var _saltLength = (_opts._saltLength() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L313"
        {
            final __value__ = _saltLength;
            if (__value__ == ((0 : go.GoInt))) {
                _saltLength = (((((((@:checkr _priv ?? throw "null pointer dereference").publicKey.n.bitLen() - (1 : go.GoInt) : go.GoInt) + (7 : go.GoInt) : go.GoInt)) / (8 : go.GoInt) : go.GoInt) - (2 : go.GoInt) : go.GoInt) - _hash.size() : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L316"
                if ((_saltLength < (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L317"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errmessagetoolong.errMessageTooLong };
                };
            } else if (__value__ == ((-1 : go.GoInt))) {
                _saltLength = _hash.size();
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L324"
                if ((_saltLength <= (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L325"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa__invalidsaltlenerr._invalidSaltLenErr };
                };
            };
        };
        var _salt = (new go.Slice<go.GoUInt8>((_saltLength : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L329"
        {
            var __tmp__ = go._internal.io.Io_readfull.readFull(_rand, _salt), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L330"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L332"
        return go._internal.crypto.rsa.Rsa__signpsswithsalt._signPSSWithSalt(_priv, _hash, _digest, _salt);
    }
