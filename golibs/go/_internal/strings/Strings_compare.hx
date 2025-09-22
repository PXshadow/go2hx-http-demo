package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function compare(_a:go.GoString, _b:go.GoString):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/compare.go#L21"
        if (_a == (_b)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/compare.go#L22"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/compare.go#L24"
        if ((_a < _b : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/compare.go#L25"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/compare.go#L27"
        return (1 : go.GoInt);
    }
