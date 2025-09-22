package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.ed25519.Ed25519.PrivateKey_asInterface) class PrivateKey_static_extension {
    @:keep
    @:tdfield
    static public function sign( _priv:go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey, _rand:go._internal.io.Io_reader.Reader, _message:go.Slice<go.GoUInt8>, _opts:go._internal.crypto.Crypto_signeropts.SignerOpts):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _priv:go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey = _priv;
        var _signature = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        var _hash = (_opts.hashFunc() : go._internal.crypto.Crypto_hash.Hash);
        var _context = ((go.Go.str() : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L91"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _opts;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signeroptsdotsigneropts.__type__godot_internaldotcryptodotCrypto_signeroptsdotSignerOpts)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_optionsdotoptions.__type__godot_internaldotcryptodoted25519dotEd25519_optionsdotOptions })) : go.Ref<go._internal.crypto.ed25519.Ed25519_options.Options>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.crypto.ed25519.Ed25519_options.Options>), _1 : false };
            }, _opts = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                _context = (@:checkr _opts ?? throw "null pointer dereference").context?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L94"
        if (_hash == ((7u32 : go._internal.crypto.Crypto_hash.Hash))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L96"
            {
                var _l = (_message.length : go.GoInt);
                if (_l != ((64 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L97"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("ed25519: bad Ed25519ph message hash length: " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa(_l)?.__copy__() : go.GoString)?.__copy__()) };
                        _signature = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L99"
            {
                var _l = (_context.length : go.GoInt);
                if ((_l > (255 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L100"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("ed25519: bad Ed25519ph context length: " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa(_l)?.__copy__() : go.GoString)?.__copy__()) };
                        _signature = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            var _signature = (new go.Slice<go.GoUInt8>((64 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L103"
            go._internal.crypto.ed25519.Ed25519__sign._sign(_signature, _priv, _message, (go.Go.str("SigEd25519 no Ed25519 collisions", 1) : go.GoString)?.__copy__(), _context?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L104"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : _signature, _1 : (null : go.Error) };
                _signature = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        } else if (((_hash == (0u32 : go._internal.crypto.Crypto_hash.Hash)) && (_context != (go.Go.str() : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L106"
            {
                var _l = (_context.length : go.GoInt);
                if ((_l > (255 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L107"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("ed25519: bad Ed25519ctx context length: " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa(_l)?.__copy__() : go.GoString)?.__copy__()) };
                        _signature = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            var _signature = (new go.Slice<go.GoUInt8>((64 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L110"
            go._internal.crypto.ed25519.Ed25519__sign._sign(_signature, _priv, _message, (go.Go.str("SigEd25519 no Ed25519 collisions", 0) : go.GoString)?.__copy__(), _context?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L111"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : _signature, _1 : (null : go.Error) };
                _signature = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        } else if (_hash == ((0u32 : go._internal.crypto.Crypto_hash.Hash))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L113"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : go._internal.crypto.ed25519.Ed25519_sign.sign(_priv, _message), _1 : (null : go.Error) };
                _signature = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L115"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("ed25519: expected opts.HashFunc() zero (unhashed message, for standard Ed25519) or SHA-512 (for Ed25519ph)" : go.GoString)) };
                _signature = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
    }
    @:keep
    @:tdfield
    static public function seed( _priv:go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey):go.Slice<go.GoUInt8> {
        @:recv var _priv:go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey = _priv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L76"
        return go._internal.bytes.Bytes_clone.clone((_priv.__slice__(0, (32 : go.GoInt)) : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey));
    }
    @:keep
    @:tdfield
    static public function equal( _priv:go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey, _x:go._internal.crypto.Crypto_privatekey.PrivateKey):Bool {
        @:recv var _priv:go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey = _priv;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_x, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_privatekeydotprivatekey.__type__godot_internaldotcryptodoted25519dotEd25519_privatekeydotPrivateKey) : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey), _1 : true };
        } catch(__exception__) {
            { _0 : (new go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey(0, 0) : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey), _1 : false };
        }, _xx = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L66"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L67"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L69"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_priv, _xx) == ((1 : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function public_( _priv:go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey):go._internal.crypto.Crypto_publickey.PublicKey {
        @:recv var _priv:go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey = _priv;
        var _publicKey = (new go.Slice<go.GoUInt8>((32 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L59"
        _publicKey.__copyTo__((_priv.__slice__((32 : go.GoInt)) : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L60"
        return new go.AnyInterface(go.Go.asInterface((_publicKey : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey), _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey));
    }
}
