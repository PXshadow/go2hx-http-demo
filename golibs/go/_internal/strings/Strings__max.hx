package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _max(_a:go.GoInt, _b:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L120"
        if ((_a > _b : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L121"
            return _a;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L123"
        return _b;
    }
