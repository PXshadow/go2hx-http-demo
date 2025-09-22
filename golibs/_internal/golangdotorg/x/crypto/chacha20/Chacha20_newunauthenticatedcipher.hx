package _internal.golangdotorg.x.crypto.chacha20;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.math.bits.Bits;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
function newUnauthenticatedCipher(_key:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher>; var _1 : go.Error; } {
        var _c = (go.Go.setRef((new _internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher() : _internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotchacha20dotchacha20_cipherdotcipher.__type___internaldotgolangdotorgdotxdotcryptodotchacha20dotChacha20_cipherdotCipher })) : go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L77"
        return _internal.golangdotorg.x.crypto.chacha20.Chacha20__newunauthenticatedcipher._newUnauthenticatedCipher(_c, _key, _nonce);
    }
