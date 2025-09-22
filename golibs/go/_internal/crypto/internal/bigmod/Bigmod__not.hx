package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function _not(_c:go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice):go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L26"
        return ((1u32 : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice) ^ _c : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice);
    }
