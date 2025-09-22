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
@:keep @:allow(go._internal.math.big.Big.Accuracy_asInterface) class Accuracy_static_extension {
    @:keep
    @:tdfield
    static public function string( _i:go._internal.math.big.Big_accuracy.Accuracy):go.GoString {
        @:recv var _i:go._internal.math.big.Big_accuracy.Accuracy = _i;
        _i = (_i - ((-1 : go._internal.math.big.Big_accuracy.Accuracy)) : go._internal.math.big.Big_accuracy.Accuracy);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/accuracy_string.go#L22"
        if (((_i < (0 : go._internal.math.big.Big_accuracy.Accuracy) : Bool) || (_i >= ((3 : go.GoInt) : go._internal.math.big.Big_accuracy.Accuracy) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/accuracy_string.go#L23"
            return ((("Accuracy(" : go.GoString) + go._internal.strconv.Strconv_formatint.formatInt(((_i + (-1 : go._internal.math.big.Big_accuracy.Accuracy) : go._internal.math.big.Big_accuracy.Accuracy) : go.GoInt64), (10 : go.GoInt))?.__copy__() : go.GoString) + (")" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/accuracy_string.go#L25"
        return (("BelowExactAbove" : go.GoString).__slice__(go._internal.math.big.Big___accuracy_index.__Accuracy_index[(_i : go.GoInt)], go._internal.math.big.Big___accuracy_index.__Accuracy_index[((_i + (1 : go._internal.math.big.Big_accuracy.Accuracy) : go._internal.math.big.Big_accuracy.Accuracy) : go.GoInt)]) : go.GoString)?.__copy__();
    }
}
