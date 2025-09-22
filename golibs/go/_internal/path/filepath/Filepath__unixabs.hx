package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _unixAbs(_path:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L313"
        if (go._internal.path.filepath.Filepath_isabs.isAbs(_path?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L314"
            return { _0 : go._internal.path.filepath.Filepath_clean.clean(_path?.__copy__())?.__copy__(), _1 : (null : go.Error) };
        };
        var __tmp__ = go._internal.os.Os_getwd.getwd(), _wd:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L317"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L318"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L320"
        return { _0 : go._internal.path.filepath.Filepath_join.join(_wd?.__copy__(), _path?.__copy__())?.__copy__(), _1 : (null : go.Error) };
    }
