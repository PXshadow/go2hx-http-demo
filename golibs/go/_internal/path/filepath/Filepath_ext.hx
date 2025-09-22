package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function ext(_path:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L286"
        {
            var _i = ((_path.length) - (1 : go.GoInt) : go.GoInt);
            while (((_i >= (0 : go.GoInt) : Bool) && !go._internal.os.Os_ispathseparator.isPathSeparator(_path[(_i : go.GoInt)]) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L287"
                if (_path[(_i : go.GoInt)] == ((46 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L288"
                    return (_path.__slice__(_i) : go.GoString).__copy__();
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L291"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
