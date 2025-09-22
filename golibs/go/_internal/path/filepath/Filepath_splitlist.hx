package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function splitList(_path:go.GoString):go.Slice<go.GoString> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L253"
        return go._internal.path.filepath.Filepath__splitlist._splitList(_path?.__copy__());
    }
