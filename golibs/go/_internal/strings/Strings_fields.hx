package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function fields(_s:go.GoString):go.Slice<go.GoString> {
        var _n = (0 : go.GoInt);
        var _wasSpace = (1 : go.GoInt);
        var _setBits = ((0 : go.GoUInt8) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L340"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _r = (_s[(_i : go.GoInt)] : go.GoUInt8);
_setBits = (_setBits | (_r) : go.GoUInt8);
var _isSpace = (go._internal.strings.Strings__asciispace._asciiSpace[(_r : go.GoInt)] : go.GoInt);
_n = (_n + ((_wasSpace & (-1 ^ _isSpace) : go.GoInt)) : go.GoInt);
_wasSpace = _isSpace;
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L348"
        if ((_setBits >= (128 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L350"
            return go._internal.strings.Strings_fieldsfunc.fieldsFunc(_s?.__copy__(), go._internal.unicode.Unicode_isspace.isSpace);
        };
        var _a = (new go.Slice<go.GoString>((_n : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
        var _na = (0 : go.GoInt);
        var _fieldStart = (0 : go.GoInt);
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L358"
        while (((_i < (_s.length) : Bool) && (go._internal.strings.Strings__asciispace._asciiSpace[(_s[(_i : go.GoInt)] : go.GoInt)] != (0 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L359"
            _i++;
        };
        _fieldStart = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L362"
        while ((_i < (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L363"
            if (go._internal.strings.Strings__asciispace._asciiSpace[(_s[(_i : go.GoInt)] : go.GoInt)] == ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L364"
                _i++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L365"
                continue;
            };
            _a[(_na : go.GoInt)] = (_s.__slice__(_fieldStart, _i) : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L368"
            _na++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L369"
            _i++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L371"
            while (((_i < (_s.length) : Bool) && (go._internal.strings.Strings__asciispace._asciiSpace[(_s[(_i : go.GoInt)] : go.GoInt)] != (0 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L372"
                _i++;
            };
            _fieldStart = _i;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L376"
        if ((_fieldStart < (_s.length) : Bool)) {
            _a[(_na : go.GoInt)] = (_s.__slice__(_fieldStart) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L379"
        return _a;
    }
