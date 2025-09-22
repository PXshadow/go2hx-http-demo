package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
function isAbs(_path:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L220"
        return (((_path.length) > (0 : go.GoInt) : Bool) && (_path[(0 : go.GoInt)] == (47 : go.GoUInt8)) : Bool);
    }
