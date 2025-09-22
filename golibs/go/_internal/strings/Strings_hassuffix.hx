package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function hasSuffix(_s:go.GoString, _suffix:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L473"
        return (((_s.length) >= (_suffix.length) : Bool) && ((_s.__slice__(((_s.length) - (_suffix.length) : go.GoInt)) : go.GoString) == _suffix) : Bool);
    }
