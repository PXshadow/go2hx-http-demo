package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
function _bitsMul64(_x:go.GoUInt64, _y:go.GoUInt64):{ var _0 : go.GoUInt64; var _1 : go.GoUInt64; } {
        var _hi = (0 : go.GoUInt64), _lo = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/bits_go1.13.go#L21"
        return go._internal.math.bits.Bits_mul64.mul64(_x, _y);
    }
