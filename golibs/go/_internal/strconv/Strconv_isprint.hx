package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function isPrint(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L542"
        if ((_r <= (255 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L543"
            if ((((32 : go.GoInt32) <= _r : Bool) && (_r <= (126 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L545"
                return true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L547"
            if ((((161 : go.GoInt32) <= _r : Bool) && (_r <= (255 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L549"
                return _r != ((173 : go.GoInt32));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L551"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L560"
        if ((((0 : go.GoInt32) <= _r : Bool) && (_r < (65536 : go.GoInt32) : Bool) : Bool)) {
            var __tv0 = (_r : go.GoUInt16), __tv1 = go._internal.strconv.Strconv__isprint16._isPrint16, __tv2 = go._internal.strconv.Strconv__isnotprint16._isNotPrint16;
var _isNotPrint = __tv2, _isPrint = __tv1, _rr = __tv0;
            var _i = (go._internal.strconv.Strconv__bsearch16._bsearch16(_isPrint, _rr) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L563"
            if ((((_i >= (_isPrint.length) : Bool) || (_rr < _isPrint[(_i & (((1 : go.GoInt) ^ (-1i64 : go.GoInt32) : go.GoInt)) : go.GoInt)] : Bool) : Bool) || (_isPrint[(_i | (1 : go.GoInt) : go.GoInt)] < _rr : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L564"
                return false;
            };
            var _j = (go._internal.strconv.Strconv__bsearch16._bsearch16(_isNotPrint, _rr) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L567"
            return ((_j >= (_isNotPrint.length) : Bool) || (_isNotPrint[(_j : go.GoInt)] != _rr) : Bool);
        };
        var __tv0 = (_r : go.GoUInt32), __tv1 = go._internal.strconv.Strconv__isprint32._isPrint32, __tv2 = go._internal.strconv.Strconv__isnotprint32._isNotPrint32;
var _isNotPrint = __tv2, _isPrint = __tv1, _rr = __tv0;
        var _i = (go._internal.strconv.Strconv__bsearch32._bsearch32(_isPrint, _rr) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L572"
        if ((((_i >= (_isPrint.length) : Bool) || (_rr < _isPrint[(_i & (((1 : go.GoInt) ^ (-1i64 : go.GoInt32) : go.GoInt)) : go.GoInt)] : Bool) : Bool) || (_isPrint[(_i | (1 : go.GoInt) : go.GoInt)] < _rr : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L573"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L575"
        if ((_r >= (131072 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L576"
            return true;
        };
        _r = (_r - ((65536 : go.GoInt32)) : go.GoInt32);
        var _j = (go._internal.strconv.Strconv__bsearch16._bsearch16(_isNotPrint, (_r : go.GoUInt16)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L580"
        return ((_j >= (_isNotPrint.length) : Bool) || (_isNotPrint[(_j : go.GoInt)] != (_r : go.GoUInt16)) : Bool);
    }
