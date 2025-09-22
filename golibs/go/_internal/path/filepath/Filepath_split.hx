package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function split(_path:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; } {
        var _dir = ("" : go.GoString), _file = ("" : go.GoString);
        var _vol = (go._internal.path.filepath.Filepath_volumename.volumeName(_path?.__copy__())?.__copy__() : go.GoString);
        var _i = ((_path.length) - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L264"
        while (((_i >= (_vol.length) : Bool) && !go._internal.os.Os_ispathseparator.isPathSeparator(_path[(_i : go.GoInt)]) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L265"
            _i--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L267"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : (_path.__slice__(0, (_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__(), _1 : (_path.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__() };
            _dir = __tmp__._0;
            _file = __tmp__._1;
            __tmp__;
        };
    }
