package go._internal.crypto.internal.edwards25519.field;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _addMul64(_v:go._internal.crypto.internal.edwards25519.field.Field_t_uint128.T_uint128, _a:go.GoUInt64, _b:go.GoUInt64):go._internal.crypto.internal.edwards25519.field.Field_t_uint128.T_uint128 {
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_a, _b), _hi:go.GoUInt64 = __tmp__._0, _lo:go.GoUInt64 = __tmp__._1;
        var __tmp__ = go._internal.math.bits.Bits_add64.add64(_lo, _v._lo, (0i64 : go.GoUInt64)), _lo:go.GoUInt64 = __tmp__._0, _c:go.GoUInt64 = __tmp__._1;
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_hi, _v._hi, _c);
            _hi = @:tmpset0 __tmp__._0;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe_generic.go#L26"
        return (new go._internal.crypto.internal.edwards25519.field.Field_t_uint128.T_uint128(_lo, _hi) : go._internal.crypto.internal.edwards25519.field.Field_t_uint128.T_uint128);
    }
