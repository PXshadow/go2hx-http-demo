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
function _min(_x:go.GoInt, _y:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L448"
        if ((_x < _y : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L449"
            return _x;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L451"
        return _y;
    }
