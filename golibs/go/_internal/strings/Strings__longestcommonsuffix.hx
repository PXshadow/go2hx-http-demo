package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _longestCommonSuffix(_a:go.GoString, _b:go.GoString):go.GoInt {
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L92"
        while (((_i < (_a.length) : Bool) && (_i < (_b.length) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L93"
            if (_a[(((_a.length) - (1 : go.GoInt) : go.GoInt) - _i : go.GoInt)] != (_b[((((_b.length) - (1 : go.GoInt) : go.GoInt) - _i : go.GoInt) : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L94"
                break;
            };
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L97"
        return _i;
    }
