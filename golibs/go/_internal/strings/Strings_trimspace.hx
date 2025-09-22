package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function trimSpace(_s:go.GoString):go.GoString {
        var _start = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1010"
        while ((_start < (_s.length) : Bool)) {
            var _c = (_s[(_start : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1012"
            if ((_c >= (128 : go.GoUInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1015"
                return go._internal.strings.Strings_trimfunc.trimFunc((_s.__slice__(_start) : go.GoString).__copy__(), go._internal.unicode.Unicode_isspace.isSpace).__copy__();
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1017"
            if (go._internal.strings.Strings__asciispace._asciiSpace[(_c : go.GoInt)] == ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1018"
                break;
            };
            _start++;
        };
        var _stop = (_s.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1024"
        while ((_stop > _start : Bool)) {
            var _c = (_s[(_stop - (1 : go.GoInt) : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1026"
            if ((_c >= (128 : go.GoUInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1028"
                return go._internal.strings.Strings_trimrightfunc.trimRightFunc((_s.__slice__(_start, _stop) : go.GoString).__copy__(), go._internal.unicode.Unicode_isspace.isSpace).__copy__();
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1030"
            if (go._internal.strings.Strings__asciispace._asciiSpace[(_c : go.GoInt)] == ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1031"
                break;
            };
            _stop--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1038"
        return (_s.__slice__(_start, _stop) : go.GoString)?.__copy__();
    }
