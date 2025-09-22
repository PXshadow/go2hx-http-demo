package _internal.golangdotorg.x.crypto.chacha20poly1305;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
import _internal.golangdotorg.x.crypto.chacha20.Chacha20;
import _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305;
function new_(_key:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L41"
        if ((_key.length) != ((32 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L42"
            return { _0 : (null : go._internal.crypto.cipher.Cipher_aead.AEAD), _1 : go._internal.errors.Errors_new_.new_(("chacha20poly1305: bad key length" : go.GoString)) };
        };
        var _ret = (go.Go.setRef(({} : _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotchacha20poly1305_t_chacha20poly1305dott_chacha20poly1305.__type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotChacha20poly1305_t_chacha20poly1305dotT_chacha20poly1305 })) : go.Ref<_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_chacha20poly1305.T_chacha20poly1305>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L45"
        ((@:checkr _ret ?? throw "null pointer dereference")._key.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_key);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L46"
        return { _0 : go.Go.asInterface(_ret, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotchacha20poly1305_t_chacha20poly1305dott_chacha20poly1305.__type___internaldotgolangdotorgdotxdotcryptodotchacha20poly1305dotChacha20poly1305_t_chacha20poly1305dotT_chacha20poly1305 })), _1 : (null : go.Error) };
    }
