package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _join(_elem:go.Slice<go.GoString>):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path_unix.go#L47"
        if (_elem != null) for (_i => _e in _elem) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path_unix.go#L48"
            if (_e != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path_unix.go#L49"
                return go._internal.path.filepath.Filepath_clean.clean(go._internal.strings.Strings_join.join((_elem.__slice__(_i) : go.Slice<go.GoString>), ((47 : go.GoInt32) : go.GoString))?.__copy__())?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path_unix.go#L52"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
