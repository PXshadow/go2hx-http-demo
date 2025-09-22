package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
function _bigEndianWord(_buf:go.Slice<go.GoUInt8>):go._internal.math.big.Big_word.Word {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1336"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1337"
            return (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint64(_buf) : go._internal.math.big.Big_word.Word);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1339"
        return (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32(_buf) : go._internal.math.big.Big_word.Word);
    }
