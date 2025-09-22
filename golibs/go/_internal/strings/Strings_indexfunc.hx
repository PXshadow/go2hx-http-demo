package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function indexFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L831"
        return go._internal.strings.Strings__indexfunc._indexFunc(_s?.__copy__(), _f, true);
    }
