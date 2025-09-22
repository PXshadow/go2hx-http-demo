package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function trimPrefix(_s:go.GoString, _prefix:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1044"
        if (go._internal.strings.Strings_hasprefix.hasPrefix(_s?.__copy__(), _prefix?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1045"
            return (_s.__slice__((_prefix.length)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1047"
        return _s?.__copy__();
    }
