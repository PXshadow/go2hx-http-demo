package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function trimFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L825"
        return go._internal.strings.Strings_trimrightfunc.trimRightFunc(go._internal.strings.Strings_trimleftfunc.trimLeftFunc(_s?.__copy__(), _f)?.__copy__(), _f)?.__copy__();
    }
