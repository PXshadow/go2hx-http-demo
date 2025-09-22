package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _isInGraphicList(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L598"
        if ((_r > (65535 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L599"
            return false;
        };
        var _rr = (_r : go.GoUInt16);
        var _i = (go._internal.strconv.Strconv__bsearch16._bsearch16(go._internal.strconv.Strconv__isgraphic._isGraphic, _rr) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L603"
        return ((_i < (go._internal.strconv.Strconv__isgraphic._isGraphic.length) : Bool) && (_rr == go._internal.strconv.Strconv__isgraphic._isGraphic[(_i : go.GoInt)]) : Bool);
    }
