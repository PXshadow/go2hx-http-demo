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
function _makeAcc(_above:Bool):go._internal.math.big.Big_accuracy.Accuracy {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L191"
        if (_above) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L192"
            return (1 : go._internal.math.big.Big_accuracy.Accuracy);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L194"
        return (-1 : go._internal.math.big.Big_accuracy.Accuracy);
    }
