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
function _umax32(_x:go.GoUInt32, _y:go.GoUInt32):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1732"
        if ((_x > _y : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1733"
            return _x;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1735"
        return _y;
    }
