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
function _validateBinaryOperands(_x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1197"
        if (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1199"
            throw new go.AnyInterface(("validateBinaryOperands called but debugFloat is not set" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1201"
        if (((@:checkr _x ?? throw "null pointer dereference")._mant.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1202"
            throw new go.AnyInterface(("empty mantissa for x" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1204"
        if (((@:checkr _y ?? throw "null pointer dereference")._mant.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1205"
            throw new go.AnyInterface(("empty mantissa for y" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
    }
