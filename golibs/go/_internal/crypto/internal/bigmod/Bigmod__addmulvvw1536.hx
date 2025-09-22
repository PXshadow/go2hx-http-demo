package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function _addMulVVW1536(_z:go.Pointer<go.GoUInt>, _x:go.Pointer<go.GoUInt>, _y:go.GoUInt):go.GoUInt {
        var _c = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat_noasm.go#L16"
        return _c = go._internal.crypto.internal.bigmod.Bigmod__addmulvvw._addMulVVW(go._internal.unsafe.Unsafe_slice.slice(_z, (48 : go.GoInt)), go._internal.unsafe.Unsafe_slice.slice(_x, (48 : go.GoInt)), _y);
    }
