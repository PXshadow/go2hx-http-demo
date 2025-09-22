package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function toUpper(_s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        var __tv0 = (true : Bool), __tv1 = (false : Bool);
var _hasLower = __tv1, _isASCII = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L652"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L654"
                if ((_c >= (128 : go.GoUInt8) : Bool)) {
                    _isASCII = false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L656"
                    break;
                };
_hasLower = (_hasLower || ((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool)) : Bool);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L661"
        if (_isASCII) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L662"
            if (!_hasLower) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L664"
                return (((go.Go.str() : go.GoString) : go.Slice<go.GoUInt8>).__append__(...(_s : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            };
            var _b = go._internal.internal.bytealg.Bytealg_makenozero.makeNoZero((_s.length));
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L667"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (_s.length) : Bool)) {
                    var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L669"
                    if ((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool)) {
                        _c = (_c - ((32 : go.GoUInt8)) : go.GoUInt8);
                    };
_b[(_i : go.GoInt)] = _c;
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L674"
            return _b;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L676"
        return go._internal.bytes.Bytes_map_.map_(go._internal.unicode.Unicode_toupper.toUpper, _s);
    }
