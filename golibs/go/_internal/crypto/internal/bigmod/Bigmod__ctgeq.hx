package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function _ctGeq(_x:go.GoUInt, _y:go.GoUInt):go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice {
        var __tmp__ = go._internal.math.bits.Bits_sub.sub(_x, _y, (0u32 : go.GoUInt)), __0:go.GoUInt = __tmp__._0, _carry:go.GoUInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L48"
        return go._internal.crypto.internal.bigmod.Bigmod__not._not((_carry : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice));
    }
