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
function _low32(_x:go._internal.math.big.Big_t_nat.T_nat):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L405"
        if ((_x.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L406"
            return (0u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L408"
        return (_x[(0 : go.GoInt)] : go.GoUInt32);
    }
