package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _hasMeta(_path:go.GoString):Bool {
        var _magicChars = (("*?[" : go.GoString) : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L365"
        if (true) {
            _magicChars = ("*?[\\" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L368"
        return go._internal.strings.Strings_containsany.containsAny(_path?.__copy__(), _magicChars?.__copy__());
    }
