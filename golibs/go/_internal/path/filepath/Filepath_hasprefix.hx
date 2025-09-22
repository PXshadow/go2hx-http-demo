package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function hasPrefix(_p:go.GoString, _prefix:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path_unix.go#L31"
        return go._internal.strings.Strings_hasprefix.hasPrefix(_p?.__copy__(), _prefix?.__copy__());
    }
