package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function hasPrefix(_s:go.GoString, _prefix:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L468"
        return (((_s.length) >= (_prefix.length) : Bool) && ((_s.__slice__((0 : go.GoInt), (_prefix.length)) : go.GoString) == _prefix) : Bool);
    }
