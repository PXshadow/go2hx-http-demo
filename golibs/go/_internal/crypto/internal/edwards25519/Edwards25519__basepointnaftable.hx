package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _basepointNafTable():go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_naflookuptable8.T_nafLookupTable8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L128"
        go._internal.crypto.internal.edwards25519.Edwards25519__basepointnaftableprecomp._basepointNafTablePrecomp._initOnce.do_(function():Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L129"
            go._internal.crypto.internal.edwards25519.Edwards25519__basepointnaftableprecomp._basepointNafTablePrecomp._table.fromP3(go._internal.crypto.internal.edwards25519.Edwards25519_newgeneratorpoint.newGeneratorPoint());
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L131"
        return (go.Go.setRef(go._internal.crypto.internal.edwards25519.Edwards25519__basepointnaftableprecomp._basepointNafTablePrecomp._table, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_naflookuptable8dott_naflookuptable8.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_naflookuptable8dotT_nafLookupTable8 })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_naflookuptable8.T_nafLookupTable8>);
    }
