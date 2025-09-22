package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _trimLeftASCII(_s:go.GoString, _as:go.Ref<go._internal.strings.Strings_t_asciiset.T_asciiSet>):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L934"
        while (((_s.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L935"
            if (!_as._contains(_s[(0 : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L936"
                break;
            };
            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L940"
        return _s?.__copy__();
    }
