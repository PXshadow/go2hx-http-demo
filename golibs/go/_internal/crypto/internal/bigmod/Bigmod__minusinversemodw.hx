package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function _minusInverseModW(_x:go.GoUInt):go.GoUInt {
        var _y = (_x : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L344"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (5 : go.GoInt) : Bool)) {
                _y = (_y * (((2u32 : go.GoUInt) - (_x * _y : go.GoUInt) : go.GoUInt)) : go.GoUInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L347"
        return -_y;
    }
