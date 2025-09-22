package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function containsRune(_s:go.GoString, _r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L71"
        return (go._internal.strings.Strings_indexrune.indexRune(_s?.__copy__(), _r) >= (0 : go.GoInt) : Bool);
    }
