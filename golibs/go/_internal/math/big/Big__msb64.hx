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
function _msb64(_x:go._internal.math.big.Big_t_nat.T_nat):go.GoUInt64 {
        var _i = ((_x.length) - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L717"
        if ((_i < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L718"
            return (0i64 : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L720"
        if ((false && ((_x[(_i : go.GoInt)] & (-2147483648u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L721"
            throw new go.AnyInterface(("x not normalized" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L723"
        {
            final __value__ = (32 : go.GoInt);
            if (__value__ == ((32 : go.GoInt))) {
                var _v = ((_x[(_i : go.GoInt)] : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L726"
                if ((_i > (0 : go.GoInt) : Bool)) {
                    _v = (_v | ((_x[(_i - (1 : go.GoInt) : go.GoInt)] : go.GoUInt64)) : go.GoUInt64);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L729"
                return _v;
            } else if (__value__ == ((64 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L731"
                return (_x[(_i : go.GoInt)] : go.GoUInt64);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L733"
        throw new go.AnyInterface(("unreachable" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
