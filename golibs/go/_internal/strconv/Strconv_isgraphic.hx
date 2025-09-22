package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function isGraphic(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L587"
        if (go._internal.strconv.Strconv_isprint.isPrint(_r)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L588"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L590"
        return go._internal.strconv.Strconv__isingraphiclist._isInGraphicList(_r);
    }
