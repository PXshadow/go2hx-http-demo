package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function _ctEq(_x:go.GoUInt, _y:go.GoUInt):go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice {
        var __tmp__ = go._internal.math.bits.Bits_sub.sub(_x, _y, (0u32 : go.GoUInt)), __0:go.GoUInt = __tmp__._0, _c1:go.GoUInt = __tmp__._1;
        var __tmp__ = go._internal.math.bits.Bits_sub.sub(_y, _x, (0u32 : go.GoUInt)), __1:go.GoUInt = __tmp__._0, _c2:go.GoUInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L40"
        return go._internal.crypto.internal.bigmod.Bigmod__not._not(((_c1 | _c2 : go.GoUInt) : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice));
    }
