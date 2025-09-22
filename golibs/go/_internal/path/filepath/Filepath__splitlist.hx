package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _splitList(_path:go.GoString):go.Slice<go.GoString> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path_unix.go#L35"
        if (_path == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path_unix.go#L36"
            return (new go.Slice<go.GoString>(0, 0, ...[]).__setString__() : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path_unix.go#L38"
        return go._internal.strings.Strings_split.split(_path?.__copy__(), ((58 : go.GoInt32) : go.GoString));
    }
