package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
function _newMACGeneric(_key:go.Ref<go.GoArray<go.GoUInt8>>):_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric.T_macGeneric {
        var _m = (new _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric.T_macGeneric() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric.T_macGeneric);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L36"
        _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__initialize._initialize(_key, (go.Go.setRef(_m._macState, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotpoly1305_t_macstatedott_macstate.__type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotPoly1305_t_macstatedotT_macState })) : go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate.T_macState>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L37"
        return _m?.__copy__();
    }
