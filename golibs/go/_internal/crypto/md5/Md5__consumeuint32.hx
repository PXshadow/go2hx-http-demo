package go._internal.crypto.md5;
import go._internal.crypto.Crypto;
import go._internal.encoding.binary.Binary;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
function _consumeUint32(_b:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoUInt32; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/md5/md5.go#L95"
        return { _0 : (_b.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>), _1 : go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_b.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>)) };
    }
