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
function _nlz(_x:go._internal.math.big.Big_word.Word):go.GoUInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L60"
        return (go._internal.math.bits.Bits_leadingzeros.leadingZeros((_x : go.GoUInt)) : go.GoUInt);
    }
