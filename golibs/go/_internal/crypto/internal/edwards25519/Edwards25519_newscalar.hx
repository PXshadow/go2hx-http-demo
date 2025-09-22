package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function newScalar():go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L58"
        return (go.Go.setRef((new go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar() : go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_scalardotscalar.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_scalardotScalar })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>);
    }
