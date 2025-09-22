package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
function _bitsSub64(_x:go.GoUInt64, _y:go.GoUInt64, _borrow:go.GoUInt64):{ var _0 : go.GoUInt64; var _1 : go.GoUInt64; } {
        var _diff = (0 : go.GoUInt64), _borrowOut = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/bits_go1.13.go#L17"
        return go._internal.math.bits.Bits_sub64.sub64(_x, _y, _borrow);
    }
