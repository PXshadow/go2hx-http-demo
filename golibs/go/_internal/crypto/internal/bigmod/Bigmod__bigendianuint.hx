package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function _bigEndianUint(_buf:go.Slice<go.GoUInt8>):go.GoUInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L184"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L185"
            return (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint64(_buf) : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L187"
        return (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32(_buf) : go.GoUInt);
    }
