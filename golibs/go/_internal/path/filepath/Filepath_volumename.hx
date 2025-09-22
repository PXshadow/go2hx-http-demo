package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function volumeName(_path:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L681"
        return go._internal.path.filepath.Filepath_fromslash.fromSlash((_path.__slice__(0, go._internal.path.filepath.Filepath__volumenamelen._volumeNameLen(_path?.__copy__())) : go.GoString)?.__copy__())?.__copy__();
    }
