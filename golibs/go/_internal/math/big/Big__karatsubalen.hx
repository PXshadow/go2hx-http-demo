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
function _karatsubaLen(_n:go.GoInt, _threshold:go.GoInt):go.GoInt {
        var _i = ((0u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L405"
        while ((_n > _threshold : Bool)) {
            _n = (_n >> ((1i64 : go.GoUInt64)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L407"
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L409"
        return (_n << _i : go.GoInt);
    }
