package go._internal.crypto.internal.edwards25519.field;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _mul64(_a:go.GoUInt64, _b:go.GoUInt64):go._internal.crypto.internal.edwards25519.field.Field_t_uint128.T_uint128 {
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_a, _b), _hi:go.GoUInt64 = __tmp__._0, _lo:go.GoUInt64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe_generic.go#L18"
        return (new go._internal.crypto.internal.edwards25519.field.Field_t_uint128.T_uint128(_lo, _hi) : go._internal.crypto.internal.edwards25519.field.Field_t_uint128.T_uint128);
    }
