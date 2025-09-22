package _internal.golangdotorg.x.crypto.chacha20poly1305;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
import _internal.golangdotorg.x.crypto.chacha20.Chacha20;
import _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305;
@:keep @:allow(_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305.T_xchacha20poly1305_asInterface) class T_xchacha20poly1305_static_extension {
    @:keep
    @:tdfield
    static public function open( _x:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305.T_xchacha20poly1305>, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _ciphertext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _x:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305.T_xchacha20poly1305> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L67"
        if ((_nonce.length) != ((24 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L68"
            throw new go.AnyInterface(("chacha20poly1305: bad nonce length passed to Open" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L70"
        if (((_ciphertext.length) < (16 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L71"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305__erropen._errOpen };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L73"
        if (((_ciphertext.length : go.GoUInt64) > (274877906896i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L74"
            throw new go.AnyInterface(("chacha20poly1305: ciphertext too large" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _c = (go.Go.setRef(({} : _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotchacha20poly1305_t_chacha20poly1305dott_chacha20poly1305.__type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotChacha20poly1305_t_chacha20poly1305dotT_chacha20poly1305 })) : go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305>);
        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20_hchacha20.hChaCha20(((@:checkr _x ?? throw "null pointer dereference")._key.__slice__(0) : go.Slice<go.GoUInt8>), (_nonce.__slice__((0 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>)), _hKey:go.Slice<go.GoUInt8> = __tmp__._0, __0:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L79"
        ((@:checkr _c ?? throw "null pointer dereference")._key.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_hKey);
        var _cNonce = (new go.Slice<go.GoUInt8>((12 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L83"
        (_cNonce.__slice__((4 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__((_nonce.__slice__((16 : go.GoInt), (24 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L85"
        return _c._open(_dst, (_cNonce.__slice__(0) : go.Slice<go.GoUInt8>), _ciphertext, _additionalData);
    }
    @:keep
    @:tdfield
    static public function seal( _x:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305.T_xchacha20poly1305>, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _plaintext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _x:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305.T_xchacha20poly1305> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L42"
        if ((_nonce.length) != ((24 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L43"
            throw new go.AnyInterface(("chacha20poly1305: bad nonce length passed to Seal" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L51"
        if (((_plaintext.length : go.GoUInt64) > (274877906880i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L52"
            throw new go.AnyInterface(("chacha20poly1305: plaintext too large" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _c = (go.Go.setRef(({} : _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotchacha20poly1305_t_chacha20poly1305dott_chacha20poly1305.__type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotChacha20poly1305_t_chacha20poly1305dotT_chacha20poly1305 })) : go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305>);
        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20_hchacha20.hChaCha20(((@:checkr _x ?? throw "null pointer dereference")._key.__slice__(0) : go.Slice<go.GoUInt8>), (_nonce.__slice__((0 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>)), _hKey:go.Slice<go.GoUInt8> = __tmp__._0, __0:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L57"
        ((@:checkr _c ?? throw "null pointer dereference")._key.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_hKey);
        var _cNonce = (new go.Slice<go.GoUInt8>((12 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L61"
        (_cNonce.__slice__((4 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__((_nonce.__slice__((16 : go.GoInt), (24 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L63"
        return _c._seal(_dst, (_cNonce.__slice__(0) : go.Slice<go.GoUInt8>), _plaintext, _additionalData);
    }
    @:keep
    @:tdfield
    static public function overhead( _:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305.T_xchacha20poly1305>):go.GoInt {
        @:recv var _:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305.T_xchacha20poly1305> = _;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L38"
        return (16 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function nonceSize( _:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305.T_xchacha20poly1305>):go.GoInt {
        @:recv var _:go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305.T_xchacha20poly1305> = _;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L34"
        return (24 : go.GoInt);
    }
}
