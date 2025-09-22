package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function dir(_path:go.GoString):go.GoString {
        var _vol = (go._internal.path.filepath.Filepath_volumename.volumeName(_path?.__copy__())?.__copy__() : go.GoString);
        var _i = ((_path.length) - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L665"
        while (((_i >= (_vol.length) : Bool) && !go._internal.os.Os_ispathseparator.isPathSeparator(_path[(_i : go.GoInt)]) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L666"
            _i--;
        };
        var _dir = (go._internal.path.filepath.Filepath_clean.clean((_path.__slice__((_vol.length), (_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__())?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L669"
        if (((_dir == ("." : go.GoString)) && ((_vol.length) > (2 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L671"
            return _vol?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L673"
        return (_vol + _dir?.__copy__() : go.GoString)?.__copy__();
    }
