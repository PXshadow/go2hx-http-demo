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
function _low64(_x:go._internal.math.big.Big_t_nat.T_nat):go.GoUInt64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L413"
        if ((_x.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L414"
            return (0i64 : go.GoUInt64);
        };
        var _v = (_x[(0 : go.GoInt)] : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L417"
        if ((true && ((_x.length) > (1 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L418"
            return (((_x[(1 : go.GoInt)] : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64) | _v : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L420"
        return _v;
    }
