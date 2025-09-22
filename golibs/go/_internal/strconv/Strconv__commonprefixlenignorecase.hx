package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _commonPrefixLenIgnoreCase(_s:go.GoString, _prefix:go.GoString):go.GoInt {
        var _n = (_prefix.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L22"
        if ((_n > (_s.length) : Bool)) {
            _n = (_s.length);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L25"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L27"
                if ((((65 : go.GoUInt8) <= _c : Bool) && (_c <= (90 : go.GoUInt8) : Bool) : Bool)) {
                    _c = (_c + ((32 : go.GoUInt8)) : go.GoUInt8);
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L30"
                if (_c != (_prefix[(_i : go.GoInt)])) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L31"
                    return _i;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L34"
        return _n;
    }
