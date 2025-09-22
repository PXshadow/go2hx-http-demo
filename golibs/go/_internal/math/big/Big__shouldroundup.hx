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
function _shouldRoundUp(_x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal>, _n:go.GoInt):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L203"
        if ((((@:checkr _x ?? throw "null pointer dereference")._mant[(_n : go.GoInt)] == (53 : go.GoUInt8)) && ((_n + (1 : go.GoInt) : go.GoInt) == ((@:checkr _x ?? throw "null pointer dereference")._mant.length)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L205"
            return ((_n > (0 : go.GoInt) : Bool) && (((((@:checkr _x ?? throw "null pointer dereference")._mant[(_n - (1 : go.GoInt) : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8)) & (1 : go.GoUInt8) : go.GoUInt8) != (0 : go.GoUInt8)) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L208"
        return ((@:checkr _x ?? throw "null pointer dereference")._mant[(_n : go.GoInt)] >= (53 : go.GoUInt8) : Bool);
    }
