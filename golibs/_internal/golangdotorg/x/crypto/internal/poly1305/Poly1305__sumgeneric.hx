package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
function _sumGeneric(_out:go.Ref<go.GoArray<go.GoUInt8>>, _msg:go.Slice<go.GoUInt8>, _key:go.Ref<go.GoArray<go.GoUInt8>>):Void {
        var _h = (_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__newmacgeneric._newMACGeneric(_key)?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric.T_macGeneric);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L30"
        _h.write(_msg);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L31"
        _h.sum(_out);
    }
