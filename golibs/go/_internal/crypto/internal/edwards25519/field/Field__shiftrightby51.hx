package go._internal.crypto.internal.edwards25519.field;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _shiftRightBy51(_a:go._internal.crypto.internal.edwards25519.field.Field_t_uint128.T_uint128):go.GoUInt64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe_generic.go#L31"
        return (((_a._hi << (13i64 : go.GoUInt64) : go.GoUInt64)) | ((_a._lo >> (51i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
    }
