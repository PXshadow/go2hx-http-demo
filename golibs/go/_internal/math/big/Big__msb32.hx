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
function _msb32(_x:go._internal.math.big.Big_t_nat.T_nat):go.GoUInt32 {
        var _i = ((_x.length) - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L699"
        if ((_i < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L700"
            return (0u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L702"
        if ((false && ((_x[(_i : go.GoInt)] & (-2147483648u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L703"
            throw new go.AnyInterface(("x not normalized" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L705"
        {
            final __value__ = (32 : go.GoInt);
            if (__value__ == ((32 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L707"
                return (_x[(_i : go.GoInt)] : go.GoUInt32);
            } else if (__value__ == ((64 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L709"
                return ((_x[(_i : go.GoInt)] >> (32i64 : go.GoUInt64) : go._internal.math.big.Big_word.Word) : go.GoUInt32);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L711"
        throw new go.AnyInterface(("unreachable" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
