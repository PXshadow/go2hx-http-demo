package _internal.golangdotorg.x.crypto.chacha20poly1305;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
import _internal.golangdotorg.x.crypto.chacha20.Chacha20;
import _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305;
@:keep @:allow(_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305.T_chacha20poly1305_asInterface) class T_chacha20poly1305_static_extension {
    @:keep
    @:tdfield
    static public function _open( _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305>, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _ciphertext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_noasm.go#L15"
        return _c._openGeneric(_dst, _nonce, _ciphertext, _additionalData);
    }
    @:keep
    @:tdfield
    static public function _seal( _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305>, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _plaintext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_noasm.go#L11"
        return _c._sealGeneric(_dst, _nonce, _plaintext, _additionalData);
    }
    @:keep
    @:tdfield
    static public function _openGeneric( _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305>, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _ciphertext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305> = _c;
        var _tag = (_ciphertext.__slice__(((_ciphertext.length) - (16 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        _ciphertext = (_ciphertext.__slice__(0, ((_ciphertext.length) - (16 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _polyKey:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20_newunauthenticatedcipher.newUnauthenticatedCipher(((@:checkr _c ?? throw "null pointer dereference")._key.__slice__(0) : go.Slice<go.GoUInt8>), _nonce), _s:go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher> = __tmp__._0, __0:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L59"
        _s.xORKeyStream((_polyKey.__slice__(0) : go.Slice<go.GoUInt8>), (_polyKey.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L60"
        _s.setCounter((1u32 : go.GoUInt32));
        var _p = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_new_.new_((go.Go.setRef(_polyKey, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L63"
        _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__writewithpadding._writeWithPadding(_p, _additionalData);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L64"
        _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__writewithpadding._writeWithPadding(_p, _ciphertext);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L65"
        _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__writeuint64._writeUint64(_p, (_additionalData.length));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L66"
        _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__writeuint64._writeUint64(_p, (_ciphertext.length));
        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__sliceforappend._sliceForAppend(_dst, (_ciphertext.length)), _ret:go.Slice<go.GoUInt8> = __tmp__._0, _out:go.Slice<go.GoUInt8> = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L69"
        if (_internal.golangdotorg.x.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap(_out, _ciphertext)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L70"
            throw new go.AnyInterface(("chacha20poly1305: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L72"
        if (!_p.verify(_tag)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L73"
            if (_out != null) for (_i => _ in _out) {
                _out[(_i : go.GoInt)] = (0 : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L76"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__erropen._errOpen };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L79"
        _s.xORKeyStream(_out, _ciphertext);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L80"
        return { _0 : _ret, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _sealGeneric( _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305>, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _plaintext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305> = _c;
        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__sliceforappend._sliceForAppend(_dst, ((_plaintext.length) + (16 : go.GoInt) : go.GoInt)), _ret:go.Slice<go.GoUInt8> = __tmp__._0, _out:go.Slice<go.GoUInt8> = __tmp__._1;
        var __tv0 = (_out.__slice__(0, (_plaintext.length)) : go.Slice<go.GoUInt8>), __tv1 = (_out.__slice__((_plaintext.length)) : go.Slice<go.GoUInt8>);
var _tag = __tv1, _ciphertext = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L33"
        if (_internal.golangdotorg.x.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap(_out, _plaintext)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L34"
            throw new go.AnyInterface(("chacha20poly1305: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _polyKey:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20_newunauthenticatedcipher.newUnauthenticatedCipher(((@:checkr _c ?? throw "null pointer dereference")._key.__slice__(0) : go.Slice<go.GoUInt8>), _nonce), _s:go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher> = __tmp__._0, __0:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L39"
        _s.xORKeyStream((_polyKey.__slice__(0) : go.Slice<go.GoUInt8>), (_polyKey.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L40"
        _s.setCounter((1u32 : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L41"
        _s.xORKeyStream(_ciphertext, _plaintext);
        var _p = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_new_.new_((go.Go.setRef(_polyKey, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L44"
        _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__writewithpadding._writeWithPadding(_p, _additionalData);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L45"
        _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__writewithpadding._writeWithPadding(_p, _ciphertext);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L46"
        _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__writeuint64._writeUint64(_p, (_additionalData.length));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L47"
        _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__writeuint64._writeUint64(_p, (_plaintext.length));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L48"
        _p.sum((_tag.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305_generic.go#L50"
        return _ret;
    }
    @:keep
    @:tdfield
    static public function open( _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305>, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _ciphertext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L72"
        if ((_nonce.length) != ((12 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L73"
            throw new go.AnyInterface(("chacha20poly1305: bad nonce length passed to Open" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L75"
        if (((_ciphertext.length) < (16 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L76"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__erropen._errOpen };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L78"
        if (((_ciphertext.length : go.GoUInt64) > (274877906896i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L79"
            throw new go.AnyInterface(("chacha20poly1305: ciphertext too large" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L82"
        return _c._open(_dst, _nonce, _ciphertext, _additionalData);
    }
    @:keep
    @:tdfield
    static public function seal( _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305>, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _plaintext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L58"
        if ((_nonce.length) != ((12 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L59"
            throw new go.AnyInterface(("chacha20poly1305: bad nonce length passed to Seal" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L62"
        if (((_plaintext.length : go.GoUInt64) > (274877906880i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L63"
            throw new go.AnyInterface(("chacha20poly1305: plaintext too large" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L66"
        return _c._seal(_dst, _nonce, _plaintext, _additionalData);
    }
    @:keep
    @:tdfield
    static public function overhead( _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305>):go.GoInt {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L54"
        return (16 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function nonceSize( _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305>):go.GoInt {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L50"
        return (12 : go.GoInt);
    }
}
