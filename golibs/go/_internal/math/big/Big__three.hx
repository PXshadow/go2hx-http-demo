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
function _three():go.Ref<go._internal.math.big.Big_float_.Float_> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L18"
        go._internal.math.big.Big__threeonce._threeOnce.do_(function():Void {
            go._internal.math.big.Big__threeonce._threeOnce._v = go._internal.math.big.Big_newfloat.newFloat((3 : go.GoFloat64));
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L21"
        return go._internal.math.big.Big__threeonce._threeOnce._v;
    }
