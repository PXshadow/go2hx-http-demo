package go._internal.crypto.sha256;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
function new224():go._internal.hash.Hash_hash.Hash {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L161"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L162"
            return go._internal.crypto.internal.boring.Boring_newsha224.newSHA224();
        };
        var _d = (go.Go.setRef(({} : go._internal.crypto.sha256.Sha256_t_digest.T_digest), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotsha256dotsha256_t_digestdott_digest.__type__godot_internaldotcryptodotsha256dotSha256_t_digestdotT_digest })) : go.Ref<go._internal.crypto.sha256.Sha256_t_digest.T_digest>);
        (@:checkr _d ?? throw "null pointer dereference")._is224 = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L166"
        _d.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha256/sha256.go#L167"
        return go.Go.asInterface(_d, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotsha256dotsha256_t_digestdott_digest.__type__godot_internaldotcryptodotsha256dotSha256_t_digestdotT_digest }));
    }
