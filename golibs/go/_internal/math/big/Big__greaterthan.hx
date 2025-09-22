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
function _greaterThan(_x1:go._internal.math.big.Big_word.Word, _x2:go._internal.math.big.Big_word.Word, _y1:go._internal.math.big.Big_word.Word, _y2:go._internal.math.big.Big_word.Word):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L717"
        return ((_x1 > _y1 : Bool) || (_x1 == (_y1) && (_x2 > _y2 : Bool) : Bool) : Bool);
    }
