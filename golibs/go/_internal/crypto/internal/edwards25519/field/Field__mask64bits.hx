package go._internal.crypto.internal.edwards25519.field;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _mask64Bits(_cond:go.GoInt):go.GoUInt64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe.go#L258"
        return (-1 ^ ((_cond : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64));
    }
