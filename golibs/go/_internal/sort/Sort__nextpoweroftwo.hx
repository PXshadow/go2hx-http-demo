package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
function _nextPowerOfTwo(_length:go.GoInt):go.GoUInt {
        var _shift = (go._internal.math.bits.Bits_len.len((_length : go.GoUInt)) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/sort/sort.go#L74"
        return ((1u32 : go.GoUInt) << _shift : go.GoUInt);
    }
