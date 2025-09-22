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
@:keep @:allow(go._internal.crypto.rsa.Rsa.PrivateKey_asInterface) class PrivateKey_static_extension {
    @:keep
    @:tdfield
    static public function precompute( _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>):Void {
        @:recv var _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey> = _priv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L584"
        if ((({
            final value = (@:checkr _priv ?? throw "null pointer dereference").precomputed._n;
            (value == null || (value : Dynamic).__nil__);
        }) && ((@:checkr _priv ?? throw "null pointer dereference").primes.length == (2 : go.GoInt)) : Bool)) {
            var _err:go.Error = (null : go.Error);
            {
                var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newmodulusfrombig.newModulusFromBig((@:checkr _priv ?? throw "null pointer dereference").publicKey.n);
                (@:checkr _priv ?? throw "null pointer dereference").precomputed._n = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L589"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L590"
                return;
            };
            {
                var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newmodulusfrombig.newModulusFromBig((@:checkr _priv ?? throw "null pointer dereference").primes[(0 : go.GoInt)]);
                (@:checkr _priv ?? throw "null pointer dereference").precomputed._p = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L593"
            if (_err != null) {
                (@:checkr _priv ?? throw "null pointer dereference").precomputed._n = null;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L596"
                return;
            };
            {
                var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newmodulusfrombig.newModulusFromBig((@:checkr _priv ?? throw "null pointer dereference").primes[(1 : go.GoInt)]);
                (@:checkr _priv ?? throw "null pointer dereference").precomputed._q = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L599"
            if (_err != null) {
                {
                    final __tmp__0 = null;
                    final __tmp__1 = null;
                    (@:checkr _priv ?? throw "null pointer dereference").precomputed._n = @:binopAssign __tmp__0;
                    (@:checkr _priv ?? throw "null pointer dereference").precomputed._p = @:binopAssign __tmp__1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L602"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L607"
        if (({
            final value = (@:checkr _priv ?? throw "null pointer dereference").precomputed.dp;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L608"
            return;
        };
        (@:checkr _priv ?? throw "null pointer dereference").precomputed.dp = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).sub((@:checkr _priv ?? throw "null pointer dereference").primes[(0 : go.GoInt)], go._internal.crypto.rsa.Rsa__bigone._bigOne);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L612"
        (@:checkr _priv ?? throw "null pointer dereference").precomputed.dp.mod((@:checkr _priv ?? throw "null pointer dereference").d, (@:checkr _priv ?? throw "null pointer dereference").precomputed.dp);
        (@:checkr _priv ?? throw "null pointer dereference").precomputed.dq = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).sub((@:checkr _priv ?? throw "null pointer dereference").primes[(1 : go.GoInt)], go._internal.crypto.rsa.Rsa__bigone._bigOne);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L615"
        (@:checkr _priv ?? throw "null pointer dereference").precomputed.dq.mod((@:checkr _priv ?? throw "null pointer dereference").d, (@:checkr _priv ?? throw "null pointer dereference").precomputed.dq);
        (@:checkr _priv ?? throw "null pointer dereference").precomputed.qinv = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).modInverse((@:checkr _priv ?? throw "null pointer dereference").primes[(1 : go.GoInt)], (@:checkr _priv ?? throw "null pointer dereference").primes[(0 : go.GoInt)]);
        var _r = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).mul((@:checkr _priv ?? throw "null pointer dereference").primes[(0 : go.GoInt)], (@:checkr _priv ?? throw "null pointer dereference").primes[(1 : go.GoInt)]);
        (@:checkr _priv ?? throw "null pointer dereference").precomputed.cRTValues = (new go.Slice<go._internal.crypto.rsa.Rsa_crtvalue.CRTValue>((((@:checkr _priv ?? throw "null pointer dereference").primes.length) - (2 : go.GoInt) : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((((@:checkr _priv ?? throw "null pointer dereference").primes.length) - (2 : go.GoInt) : go.GoInt).toBasic() > 0 ? (((@:checkr _priv ?? throw "null pointer dereference").primes.length) - (2 : go.GoInt) : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.crypto.rsa.Rsa_crtvalue.CRTValue)]) : go.Slice<go._internal.crypto.rsa.Rsa_crtvalue.CRTValue>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L621"
        {
            var _i = (2 : go.GoInt);
            while ((_i < ((@:checkr _priv ?? throw "null pointer dereference").primes.length) : Bool)) {
                var _prime = (@:checkr _priv ?? throw "null pointer dereference").primes[(_i : go.GoInt)];
var _values = (go.Go.setRef((@:checkr _priv ?? throw "null pointer dereference").precomputed.cRTValues[(_i - (2 : go.GoInt) : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_crtvaluedotcrtvalue.__type__godot_internaldotcryptodotrsadotRsa_crtvaluedotCRTValue })) : go.Ref<go._internal.crypto.rsa.Rsa_crtvalue.CRTValue>);
(@:checkr _values ?? throw "null pointer dereference").exp = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).sub(_prime, go._internal.crypto.rsa.Rsa__bigone._bigOne);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L626"
                (@:checkr _values ?? throw "null pointer dereference").exp.mod((@:checkr _priv ?? throw "null pointer dereference").d, (@:checkr _values ?? throw "null pointer dereference").exp);
(@:checkr _values ?? throw "null pointer dereference").r = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).set(_r);
(@:checkr _values ?? throw "null pointer dereference").coeff = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).modInverse(_r, _prime);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L631"
                _r.mul(_r, _prime);
                _i++;
            };
        };
    }
    @:keep
    @:tdfield
    static public function validate( _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>):go.Error {
        @:recv var _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey> = _priv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L231"
        {
            var _err = (go._internal.crypto.rsa.Rsa__checkpub._checkPub((go.Go.setRef((@:checkr _priv ?? throw "null pointer dereference").publicKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>)) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L232"
                return _err;
            };
        };
        var _modulus = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).set(go._internal.crypto.rsa.Rsa__bigone._bigOne);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L237"
        if ((@:checkr _priv ?? throw "null pointer dereference").primes != null) for (__0 => _prime in (@:checkr _priv ?? throw "null pointer dereference").primes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L239"
            if ((_prime.cmp(go._internal.crypto.rsa.Rsa__bigone._bigOne) <= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L240"
                return go._internal.errors.Errors_new_.new_(("crypto/rsa: invalid prime value" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L242"
            _modulus.mul(_modulus, _prime);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L244"
        if (_modulus.cmp((@:checkr _priv ?? throw "null pointer dereference").publicKey.n) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L245"
            return go._internal.errors.Errors_new_.new_(("crypto/rsa: invalid modulus" : go.GoString));
        };
        var _congruence = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _de = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).setInt64(((@:checkr _priv ?? throw "null pointer dereference").publicKey.e : go.GoInt64));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L255"
        _de.mul(_de, (@:checkr _priv ?? throw "null pointer dereference").d);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L256"
        if ((@:checkr _priv ?? throw "null pointer dereference").primes != null) for (__1 => _prime in (@:checkr _priv ?? throw "null pointer dereference").primes) {
            var _pminus1 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).sub(_prime, go._internal.crypto.rsa.Rsa__bigone._bigOne);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L258"
            _congruence.mod(_de, _pminus1);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L259"
            if (_congruence.cmp(go._internal.crypto.rsa.Rsa__bigone._bigOne) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L260"
                return go._internal.errors.Errors_new_.new_(("crypto/rsa: invalid exponents" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L263"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function decrypt( _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _rand:go._internal.io.Io_reader.Reader, _ciphertext:go.Slice<go.GoUInt8>, _opts:go._internal.crypto.Crypto_decrypteropts.DecrypterOpts):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey> = _priv;
        var _plaintext = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L172"
        if (_opts == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L173"
            return ({
                @:explicitConversion final __tmp__ = go._internal.crypto.rsa.Rsa_decryptpkcs1v15.decryptPKCS1v15(_rand, _priv, _ciphertext);
                { _0 : __tmp__._0, _1 : __tmp__._1 };
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L176"
        {
            final __type__ = _opts;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_oaepoptionsdotoaepoptions.__type__godot_internaldotcryptodotrsadotRsa_oaepoptionsdotOAEPOptions }))) {
                var _opts:go.Ref<go._internal.crypto.rsa.Rsa_oaepoptions.OAEPOptions> = __type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_oaepoptions.OAEPOptions>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_oaepoptions.OAEPOptions>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_oaepoptions.OAEPOptions>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L178"
                if ((@:checkr _opts ?? throw "null pointer dereference").mGFHash == ((0u32 : go._internal.crypto.Crypto_hash.Hash))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L179"
                    return ({
                        @:explicitConversion final __tmp__ = go._internal.crypto.rsa.Rsa__decryptoaep._decryptOAEP((@:checkr _opts ?? throw "null pointer dereference").hash.new_(), (@:checkr _opts ?? throw "null pointer dereference").hash.new_(), _rand, _priv, _ciphertext, (@:checkr _opts ?? throw "null pointer dereference").label);
                        { _0 : __tmp__._0, _1 : __tmp__._1 };
                    });
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L181"
                    return ({
                        @:explicitConversion final __tmp__ = go._internal.crypto.rsa.Rsa__decryptoaep._decryptOAEP((@:checkr _opts ?? throw "null pointer dereference").hash.new_(), (@:checkr _opts ?? throw "null pointer dereference").mGFHash.new_(), _rand, _priv, _ciphertext, (@:checkr _opts ?? throw "null pointer dereference").label);
                        { _0 : __tmp__._0, _1 : __tmp__._1 };
                    });
                };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pkcs1v15decryptoptionsdotpkcs1v15decryptoptions.__type__godot_internaldotcryptodotrsadotRsa_pkcs1v15decryptoptionsdotPKCS1v15DecryptOptions }))) {
                var _opts:go.Ref<go._internal.crypto.rsa.Rsa_pkcs1v15decryptoptions.PKCS1v15DecryptOptions> = __type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_pkcs1v15decryptoptions.PKCS1v15DecryptOptions>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_pkcs1v15decryptoptions.PKCS1v15DecryptOptions>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_pkcs1v15decryptoptions.PKCS1v15DecryptOptions>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L185"
                {
                    var _l = ((@:checkr _opts ?? throw "null pointer dereference").sessionKeyLen : go.GoInt);
                    if ((_l > (0 : go.GoInt) : Bool)) {
                        _plaintext = (new go.Slice<go.GoUInt8>((_l : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L187"
                        {
                            var __tmp__ = go._internal.io.Io_readfull.readFull(_rand, _plaintext), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L188"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                                    _plaintext = __tmp__._0;
                                    _err = __tmp__._1;
                                    __tmp__;
                                };
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L190"
                        {
                            var _err = (go._internal.crypto.rsa.Rsa_decryptpkcs1v15sessionkey.decryptPKCS1v15SessionKey(_rand, _priv, _ciphertext, _plaintext) : go.Error);
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L191"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                                    _plaintext = __tmp__._0;
                                    _err = __tmp__._1;
                                    __tmp__;
                                };
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L193"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : _plaintext, _1 : (null : go.Error) };
                            _plaintext = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L195"
                        return ({
                            @:explicitConversion final __tmp__ = go._internal.crypto.rsa.Rsa_decryptpkcs1v15.decryptPKCS1v15(_rand, _priv, _ciphertext);
                            { _0 : __tmp__._0, _1 : __tmp__._1 };
                        });
                    };
                };
            } else {
                var _opts:go._internal.crypto.Crypto_decrypteropts.DecrypterOpts = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L199"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("crypto/rsa: invalid options for Decrypt" : go.GoString)) };
                    _plaintext = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function sign( _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _rand:go._internal.io.Io_reader.Reader, _digest:go.Slice<go.GoUInt8>, _opts:go._internal.crypto.Crypto_signeropts.SignerOpts):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey> = _priv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L161"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _opts;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signeroptsdotsigneropts.__type__godot_internaldotcryptodotCrypto_signeroptsdotSignerOpts)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions })) : go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>), _1 : false };
            }, _pssOpts = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L162"
                return go._internal.crypto.rsa.Rsa_signpss.signPSS(_rand, _priv, (@:checkr _pssOpts ?? throw "null pointer dereference").hash, _digest, _pssOpts);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L165"
        return go._internal.crypto.rsa.Rsa_signpkcs1v15.signPKCS1v15(_rand, _priv, _opts.hashFunc(), _digest);
    }
    @:keep
    @:tdfield
    static public function equal( _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _x:go._internal.crypto.Crypto_privatekey.PrivateKey):Bool {
        @:recv var _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey> = _priv;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey })) : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>), _1 : false };
        }, _xx = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L129"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L130"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L132"
        if ((!(@:checkr _priv ?? throw "null pointer dereference").publicKey.equal(new go.AnyInterface(go.Go.asInterface((go.Go.setRef((@:checkr _xx ?? throw "null pointer dereference").publicKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })))) || !go._internal.crypto.rsa.Rsa__bigintequal._bigIntEqual((@:checkr _priv ?? throw "null pointer dereference").d, (@:checkr _xx ?? throw "null pointer dereference").d) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L133"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L135"
        if (((@:checkr _priv ?? throw "null pointer dereference").primes.length) != (((@:checkr _xx ?? throw "null pointer dereference").primes.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L136"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L138"
        if ((@:checkr _priv ?? throw "null pointer dereference").primes != null) for (_i => _ in (@:checkr _priv ?? throw "null pointer dereference").primes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L139"
            if (!go._internal.crypto.rsa.Rsa__bigintequal._bigIntEqual((@:checkr _priv ?? throw "null pointer dereference").primes[(_i : go.GoInt)], (@:checkr _xx ?? throw "null pointer dereference").primes[(_i : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L140"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L143"
        return true;
    }
    @:keep
    @:tdfield
    static public function public_( _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>):go._internal.crypto.Crypto_publickey.PublicKey {
        @:recv var _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey> = _priv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L122"
        return new go.AnyInterface(go.Go.asInterface((go.Go.setRef((@:checkr _priv ?? throw "null pointer dereference").publicKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })));
    }
    @:embedded
    @:embeddededffieldsffun
    public static function size( __self__:go._internal.crypto.rsa.Rsa_privatekey.PrivateKey):go.GoInt return @:_5 __self__.size();
}
