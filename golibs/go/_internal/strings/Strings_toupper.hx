package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function toUpper(_s:go.GoString):go.GoString {
        var __tv0 = (true : Bool), __tv1 = (false : Bool);
var _hasLower = __tv1, _isASCII = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L603"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L605"
                if ((_c >= (128 : go.GoUInt8) : Bool)) {
                    _isASCII = false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L607"
                    break;
                };
_hasLower = (_hasLower || ((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool)) : Bool);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L612"
        if (_isASCII) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L613"
            if (!_hasLower) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L614"
                return _s?.__copy__();
            };
            var _b:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder), _pos:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L620"
            _b.grow((_s.length));
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L621"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (_s.length) : Bool)) {
                    var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L623"
                    if ((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool)) {
                        _c = (_c - ((32 : go.GoUInt8)) : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L625"
                        if ((_pos < _i : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L626"
                            _b.writeString((_s.__slice__(_pos, _i) : go.GoString).__copy__());
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L628"
                        _b.writeByte(_c);
                        _pos = (_i + (1 : go.GoInt) : go.GoInt);
                    };
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L632"
            if ((_pos < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L633"
                _b.writeString((_s.__slice__(_pos) : go.GoString)?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L635"
            return (_b.string() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L637"
        return go._internal.strings.Strings_map_.map_(go._internal.unicode.Unicode_toupper.toUpper, _s?.__copy__())?.__copy__();
    }
