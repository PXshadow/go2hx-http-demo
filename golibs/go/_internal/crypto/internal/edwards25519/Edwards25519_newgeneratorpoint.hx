package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function newGeneratorPoint():go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L85"
        return (go.Go.setRef(({} : go._internal.crypto.internal.edwards25519.Edwards25519_point.Point), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_pointdotpoint.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_pointdotPoint })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>).set(go._internal.crypto.internal.edwards25519.Edwards25519__generator._generator);
    }
