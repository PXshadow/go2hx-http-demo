package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function glob(_pattern:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        var _matches = (null : go.Slice<go.GoString>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L243"
        return go._internal.path.filepath.Filepath__globwithlimit._globWithLimit(_pattern?.__copy__(), (0 : go.GoInt));
    }
