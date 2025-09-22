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
function _pow(_x:go._internal.math.big.Big_word.Word, _n:go.GoInt):go._internal.math.big.Big_word.Word {
        var _p = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        _p = (1u32 : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L48"
        while ((_n > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L49"
            if ((_n & (1 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                _p = (_p * (_x) : go._internal.math.big.Big_word.Word);
            };
            _x = (_x * (_x) : go._internal.math.big.Big_word.Word);
            _n = (_n >> ((1i64 : go.GoUInt64)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L55"
        return _p;
    }
