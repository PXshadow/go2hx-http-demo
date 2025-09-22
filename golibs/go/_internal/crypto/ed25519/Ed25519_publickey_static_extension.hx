package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.ed25519.Ed25519.PublicKey_asInterface) class PublicKey_static_extension {
    @:keep
    @:tdfield
    static public function equal( _pub:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey, _x:go._internal.crypto.Crypto_publickey.PublicKey):Bool {
        @:recv var _pub:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey = _pub;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_x, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey), _1 : true };
        } catch(__exception__) {
            { _0 : (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey), _1 : false };
        }, _xx = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L47"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L48"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L50"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_pub, _xx) == ((1 : go.GoInt));
    }
}
