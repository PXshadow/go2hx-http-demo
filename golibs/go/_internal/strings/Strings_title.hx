package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function title(_s:go.GoString):go.GoString {
        var _prev = (32 : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L787"
        return go._internal.strings.Strings_map_.map_(function(_r:go.GoInt32):go.GoInt32 {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L789"
            if (go._internal.strings.Strings__isseparator._isSeparator(_prev)) {
                _prev = _r;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L791"
                return go._internal.unicode.Unicode_totitle.toTitle(_r);
            };
            _prev = _r;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L794"
            return _r;
        }, _s?.__copy__())?.__copy__();
    }
