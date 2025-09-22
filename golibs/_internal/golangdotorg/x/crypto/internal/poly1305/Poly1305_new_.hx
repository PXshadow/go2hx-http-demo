package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
function new_(_key:go.Ref<go.GoArray<go.GoUInt8>>):go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC> {
        var _m = (go.Go.setRef((new _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotpoly1305_macdotmac.__type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotPoly1305_macdotMAC })) : go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L52"
        _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__initialize._initialize(_key, (go.Go.setRef((@:checkr _m ?? throw "null pointer dereference")._mac._macGeneric._macState, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotpoly1305_t_macstatedott_macstate.__type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotPoly1305_t_macstatedotT_macState })) : go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate.T_macState>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L53"
        return _m;
    }
