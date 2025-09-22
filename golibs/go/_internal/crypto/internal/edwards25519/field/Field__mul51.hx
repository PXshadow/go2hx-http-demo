package go._internal.crypto.internal.edwards25519.field;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _mul51(_a:go.GoUInt64, _b:go.GoUInt32):{ var _0 : go.GoUInt64; var _1 : go.GoUInt64; } {
        var _lo = (0 : go.GoUInt64), _hi = (0 : go.GoUInt64);
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_a, (_b : go.GoUInt64)), _mh:go.GoUInt64 = __tmp__._0, _ml:go.GoUInt64 = __tmp__._1;
        _lo = (_ml & (2251799813685247i64 : go.GoUInt64) : go.GoUInt64);
        _hi = (((_mh << (13i64 : go.GoUInt64) : go.GoUInt64)) | ((_ml >> (51i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L335"
        return { _0 : _lo, _1 : _hi };
    }
