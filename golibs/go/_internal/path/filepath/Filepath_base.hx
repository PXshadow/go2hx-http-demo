package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function base(_path:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L632"
        if (_path == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L633"
            return ("." : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L636"
        while ((((_path.length) > (0 : go.GoInt) : Bool) && go._internal.os.Os_ispathseparator.isPathSeparator(_path[((_path.length) - (1 : go.GoInt) : go.GoInt)]) : Bool)) {
            _path = (_path.__slice__((0 : go.GoInt), ((_path.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        _path = (_path.__slice__((go._internal.path.filepath.Filepath_volumename.volumeName(_path?.__copy__()).length)) : go.GoString)?.__copy__();
        var _i = ((_path.length) - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L643"
        while (((_i >= (0 : go.GoInt) : Bool) && !go._internal.os.Os_ispathseparator.isPathSeparator(_path[(_i : go.GoInt)]) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L644"
            _i--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L646"
        if ((_i >= (0 : go.GoInt) : Bool)) {
            _path = (_path.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L650"
        if (_path == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L651"
            return ((47 : go.GoInt32) : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L653"
        return _path?.__copy__();
    }
