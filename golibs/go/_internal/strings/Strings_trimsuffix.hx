package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function trimSuffix(_s:go.GoString, _suffix:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1053"
        if (go._internal.strings.Strings_hassuffix.hasSuffix(_s?.__copy__(), _suffix?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1054"
            return (_s.__slice__(0, ((_s.length) - (_suffix.length) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1056"
        return _s?.__copy__();
    }
