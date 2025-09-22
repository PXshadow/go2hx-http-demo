package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
function base(_path:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L200"
        if (_path == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L201"
            return ("." : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L204"
        while ((((_path.length) > (0 : go.GoInt) : Bool) && (_path[((_path.length) - (1 : go.GoInt) : go.GoInt)] == (47 : go.GoUInt8)) : Bool)) {
            _path = (_path.__slice__((0 : go.GoInt), ((_path.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L208"
        {
            var _i = (go._internal.path.Path__lastslash._lastSlash(_path?.__copy__()) : go.GoInt);
            if ((_i >= (0 : go.GoInt) : Bool)) {
                _path = (_path.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L212"
        if (_path == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L213"
            return ("/" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L215"
        return _path?.__copy__();
    }
