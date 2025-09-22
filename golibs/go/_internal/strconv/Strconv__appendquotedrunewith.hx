package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _appendQuotedRuneWith(_buf:go.Slice<go.GoUInt8>, _r:go.GoInt32, _quote:go.GoUInt8, aSCIIonly:Bool, _graphicOnly:Bool):go.Slice<go.GoUInt8> {
        _buf = (_buf.__append__(_quote) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L60"
        if (!go._internal.unicode.utf8.Utf8_validrune.validRune(_r)) {
            _r = (65533 : go.GoInt32);
        };
        _buf = go._internal.strconv.Strconv__appendescapedrune._appendEscapedRune(_buf, _r, _quote, aSCIIonly, _graphicOnly);
        _buf = (_buf.__append__(_quote) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L65"
        return _buf;
    }
