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
function _appendZeros(_buf:go.Slice<go.GoUInt8>, _n:go.GoInt):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L193"
        while ((_n > (0 : go.GoInt) : Bool)) {
            _buf = (_buf.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _n--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L196"
        return _buf;
    }
