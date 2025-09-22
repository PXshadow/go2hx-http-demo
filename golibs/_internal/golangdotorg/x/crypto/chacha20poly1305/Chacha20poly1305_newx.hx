package _internal.golangdotorg.x.crypto.chacha20poly1305;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
import _internal.golangdotorg.x.crypto.chacha20.Chacha20;
import _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305;
function newX(_key:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L25"
        if ((_key.length) != ((32 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L26"
            return { _0 : (null : go._internal.crypto.cipher.Cipher_aead.AEAD), _1 : go._internal.errors.Errors_new_.new_(("chacha20poly1305: bad key length" : go.GoString)) };
        };
        var _ret = (go.Go.setRef(({} : _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305.T_xchacha20poly1305), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotchacha20poly1305_t_xchacha20poly1305dott_xchacha20poly1305.__type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotChacha20poly1305_t_xchacha20poly1305dotT_xchacha20poly1305 })) : go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305.T_xchacha20poly1305>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L29"
        ((@:checkr _ret ?? throw "null pointer dereference")._key.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_key);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/xchacha20poly1305.go#L30"
        return { _0 : go.Go.asInterface(_ret, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotchacha20poly1305_t_xchacha20poly1305dott_xchacha20poly1305.__type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotChacha20poly1305_t_xchacha20poly1305dotT_xchacha20poly1305 })), _1 : (null : go.Error) };
    }
