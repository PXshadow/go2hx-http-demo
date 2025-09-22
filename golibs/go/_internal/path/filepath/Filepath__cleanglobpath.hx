package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _cleanGlobPath(_path:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L297"
        {
            final __value__ = _path;
            if (__value__ == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L299"
                return ("." : go.GoString);
            } else if (__value__ == (((47 : go.GoInt32) : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L302"
                return _path?.__copy__();
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L304"
                return (_path.__slice__((0 : go.GoInt), ((_path.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
            };
        };
    }
