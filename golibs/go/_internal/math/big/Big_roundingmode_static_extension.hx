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
@:keep @:allow(go._internal.math.big.Big.RoundingMode_asInterface) class RoundingMode_static_extension {
    @:keep
    @:tdfield
    static public function string( _i:go._internal.math.big.Big_roundingmode.RoundingMode):go.GoString {
        @:recv var _i:go._internal.math.big.Big_roundingmode.RoundingMode = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/roundingmode_string.go#L24"
        if ((_i >= ((6 : go.GoInt) : go._internal.math.big.Big_roundingmode.RoundingMode) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/roundingmode_string.go#L25"
            return ((("RoundingMode(" : go.GoString) + go._internal.strconv.Strconv_formatint.formatInt((_i : go.GoInt64), (10 : go.GoInt))?.__copy__() : go.GoString) + (")" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/roundingmode_string.go#L27"
        return (("ToNearestEvenToNearestAwayToZeroAwayFromZeroToNegativeInfToPositiveInf" : go.GoString).__slice__(go._internal.math.big.Big___roundingmode_index.__RoundingMode_index[(_i : go.GoInt)], go._internal.math.big.Big___roundingmode_index.__RoundingMode_index[((_i + (1 : go._internal.math.big.Big_roundingmode.RoundingMode) : go._internal.math.big.Big_roundingmode.RoundingMode) : go.GoInt)]) : go.GoString)?.__copy__();
    }
}
