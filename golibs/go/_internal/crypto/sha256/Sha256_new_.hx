package go._internal.crypto.sha256;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
function new_():go._internal.hash.Hash_hash.Hash {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L151"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L152"
            return go._internal.crypto.internal.boring.Boring_newsha256.newSHA256();
        };
        var _d = (go.Go.setRef(({} : go._internal.crypto.sha256.Sha256_t_digest.T_digest), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotsha256dotsha256_t_digestdott_digest.__type__godot_internaldotcryptodotsha256dotSha256_t_digestdotT_digest })) : go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L155"
        _d.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L156"
        return go.Go.asInterface(_d, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotsha256dotsha256_t_digestdott_digest.__type__godot_internaldotcryptodotsha256dotSha256_t_digestdotT_digest }));
    }
