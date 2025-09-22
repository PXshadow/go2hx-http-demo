package go._internal.crypto.sha512;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
function new384():go._internal.hash.Hash_hash.Hash {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L233"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L234"
            return go._internal.crypto.internal.boring.Boring_newsha384.newSHA384();
        };
        var _d = (go.Go.setRef(({ _function : (6u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.sha512.Sha512_t_digest.T_digest), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotsha512dotsha512_t_digestdott_digest.__type__godot_internaldotcryptodotsha512dotSha512_t_digestdotT_digest })) : go.Ref<go._internal.crypto.sha512.Sha512_t_digest.T_digest>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L237"
        _d.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/sha512/sha512.go#L238"
        return go.Go.asInterface(_d, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotsha512dotsha512_t_digestdott_digest.__type__godot_internaldotcryptodotsha512dotSha512_t_digestdotT_digest }));
    }
