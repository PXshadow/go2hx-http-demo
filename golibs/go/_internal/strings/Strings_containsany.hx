package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function containsAny(_s:go.GoString, _chars:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L66"
        return (go._internal.strings.Strings_indexany.indexAny(_s?.__copy__(), _chars?.__copy__()) >= (0 : go.GoInt) : Bool);
    }
