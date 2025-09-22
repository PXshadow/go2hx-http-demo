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
function _same(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L710"
        return (((_x.length) == ((_y.length)) && ((_x.length) > (0 : go.GoInt) : Bool) : Bool) && (go.Go.pointer(_x[(0 : go.GoInt)]) == go.Go.pointer(_y[(0 : go.GoInt)])) : Bool);
    }
