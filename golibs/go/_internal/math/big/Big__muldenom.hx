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
function _mulDenom(_z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L457"
        if (((_x.length == (0 : go.GoInt)) && (_y.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L459"
            return _z._setWord((1u32 : go._internal.math.big.Big_word.Word));
        } else if ((_x.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L461"
            return _z._set(_y);
        } else if ((_y.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L463"
            return _z._set(_x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L465"
        return _z._mul(_x, _y);
    }
