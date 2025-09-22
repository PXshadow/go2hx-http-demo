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
function _reciprocalWord(_d1:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_word.Word {
        var _u = ((_d1 << go._internal.math.big.Big__nlz._nlz(_d1) : go._internal.math.big.Big_word.Word) : go.GoUInt);
        var _x1 = (-1 ^ _u : go.GoUInt);
        var _x0 = ((-1u32 : go.GoUInt) : go.GoUInt);
        var __tmp__ = go._internal.math.bits.Bits_div.div(_x1, _x0, _u), _rec:go.GoUInt = __tmp__._0, __7:go.GoUInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L276"
        return (_rec : go._internal.math.big.Big_word.Word);
    }
