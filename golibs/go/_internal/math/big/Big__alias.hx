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
function _alias(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L375"
        return (((_x.capacity > (0 : go.GoInt) : Bool) && (_y.capacity > (0 : go.GoInt) : Bool) : Bool) && (go.Go.pointer((_x.__slice__((0 : go.GoInt), _x.capacity) : go._internal.math.big.Big_t_nat.T_nat)[(_x.capacity - (1 : go.GoInt) : go.GoInt)]) == go.Go.pointer((_y.__slice__((0 : go.GoInt), _y.capacity) : go._internal.math.big.Big_t_nat.T_nat)[(_y.capacity - (1 : go.GoInt) : go.GoInt)])) : Bool);
    }
