package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function _bitLen(_n:go.GoUInt):go.GoInt {
        var _len:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L375"
        while (_n != ((0u32 : go.GoUInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L376"
            _len++;
            _n = (_n >> ((1i64 : go.GoUInt64)) : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L379"
        return _len;
    }
