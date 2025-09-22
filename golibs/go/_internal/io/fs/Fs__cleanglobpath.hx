package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function _cleanGlobPath(_path:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L87"
        {
            final __value__ = _path;
            if (__value__ == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L89"
                return ("." : go.GoString);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L91"
                return (_path.__slice__((0 : go.GoInt), ((_path.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
            };
        };
    }
