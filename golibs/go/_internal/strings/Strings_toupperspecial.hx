package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function toUpperSpecial(_c:go._internal.unicode.Unicode_specialcase.SpecialCase, _s:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L687"
        return go._internal.strings.Strings_map_.map_(_c.toUpper, _s?.__copy__())?.__copy__();
    }
