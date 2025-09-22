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
@:keep @:allow(go._internal.crypto.rsa.Rsa.PublicKey_asInterface) class PublicKey_static_extension {
    @:keep
    @:tdfield
    static public function equal( _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>, _x:go._internal.crypto.Crypto_publickey.PublicKey):Bool {
        @:recv var _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey> = _pub;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : false };
        }, _xx = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L63"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L64"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L66"
        return (go._internal.crypto.rsa.Rsa__bigintequal._bigIntEqual((@:checkr _pub ?? throw "null pointer dereference").n, (@:checkr _xx ?? throw "null pointer dereference").n) && ((@:checkr _pub ?? throw "null pointer dereference").e == (@:checkr _xx ?? throw "null pointer dereference").e) : Bool);
    }
    @:keep
    @:tdfield
    static public function size( _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>):go.GoInt {
        @:recv var _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey> = _pub;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L57"
        return ((((@:checkr _pub ?? throw "null pointer dereference").n.bitLen() + (7 : go.GoInt) : go.GoInt)) / (8 : go.GoInt) : go.GoInt);
    }
}
