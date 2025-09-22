package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function replaceAll(_s:go.GoString, _old:go.GoString, _new_:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1105"
        return go._internal.strings.Strings_replace.replace(_s?.__copy__(), _old?.__copy__(), _new_?.__copy__(), (-1 : go.GoInt))?.__copy__();
    }
