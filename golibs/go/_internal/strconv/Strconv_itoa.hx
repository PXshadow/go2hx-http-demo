package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function itoa(_i:go.GoInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L35"
        return go._internal.strconv.Strconv_formatint.formatInt((_i : go.GoInt64), (10 : go.GoInt))?.__copy__();
    }
