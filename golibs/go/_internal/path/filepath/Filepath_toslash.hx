package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function toSlash(_path:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L232"
        if (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L233"
            return _path?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L235"
        return go._internal.strings.Strings_replaceall.replaceAll(_path?.__copy__(), ((47 : go.GoInt32) : go.GoString), ("/" : go.GoString))?.__copy__();
    }
