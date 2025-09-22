package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _basepointTable():go.Ref<go.GoArray<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinelookuptable.T_affineLookupTable>> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L12"
        go._internal.crypto.internal.edwards25519.Edwards25519__basepointtableprecomp._basepointTablePrecomp._initOnce.do_(function():Void {
            var _p = go._internal.crypto.internal.edwards25519.Edwards25519_newgeneratorpoint.newGeneratorPoint();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L14"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (32 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L15"
                    go._internal.crypto.internal.edwards25519.Edwards25519__basepointtableprecomp._basepointTablePrecomp._table[(_i : go.GoInt)].fromP3(_p);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L16"
                    {
                        var _j = (0 : go.GoInt);
                        while ((_j < (8 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L17"
                            _p.add(_p, _p);
                            _j++;
                        };
                    };
                    _i++;
                };
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalarmult.go#L21"
        return (go.Go.setRef(go._internal.crypto.internal.edwards25519.Edwards25519__basepointtableprecomp._basepointTablePrecomp._table, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_affinelookuptabledott_affinelookuptable.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_affinelookuptabledotT_affineLookupTable }, 32) })) : go.Ref<go.GoArray<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinelookuptable.T_affineLookupTable>>);
    }
