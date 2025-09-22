package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function trimRightFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):go.GoString {
        var _i = (go._internal.strings.Strings__lastindexfunc._lastIndexFunc(_s?.__copy__(), _f, false) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L813"
        if (((_i >= (0 : go.GoInt) : Bool) && (_s[(_i : go.GoInt)] >= (128 : go.GoUInt8) : Bool) : Bool)) {
            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_s.__slice__(_i) : go.GoString)?.__copy__()), __0:go.GoInt32 = __tmp__._0, _wid:go.GoInt = __tmp__._1;
            _i = (_i + (_wid) : go.GoInt);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L817"
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L819"
        return (_s.__slice__((0 : go.GoInt), _i) : go.GoString)?.__copy__();
    }
