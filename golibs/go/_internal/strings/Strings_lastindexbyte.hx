package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function lastIndexByte(_s:go.GoString, _c:go.GoUInt8):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L230"
        {
            var _i = ((_s.length) - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L231"
                if (_s[(_i : go.GoInt)] == (_c)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L232"
                    return _i;
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L235"
        return (-1 : go.GoInt);
    }
