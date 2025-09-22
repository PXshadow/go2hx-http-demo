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
function _fnorm(_m:go._internal.math.big.Big_t_nat.T_nat):go.GoInt64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L584"
        if ((false && (((_m.length == (0 : go.GoInt)) || (_m[((_m.length) - (1 : go.GoInt) : go.GoInt)] == (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L585"
            throw new go.AnyInterface(("msw of mantissa is 0" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _s = (go._internal.math.big.Big__nlz._nlz(_m[((_m.length) - (1 : go.GoInt) : go.GoInt)]) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L588"
        if ((_s > (0u32 : go.GoUInt) : Bool)) {
            var _c = (go._internal.math.big.Big__shlvu._shlVU(_m, _m, _s) : go._internal.math.big.Big_word.Word);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L590"
            if ((false && (_c != (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L591"
                throw new go.AnyInterface(("nlz or shlVU incorrect" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L594"
        return (_s : go.GoInt64);
    }
