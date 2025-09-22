package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function _ctMask(_on:go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice):go.GoUInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L32"
        return -(_on : go.GoUInt);
    }
