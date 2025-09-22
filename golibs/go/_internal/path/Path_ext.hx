package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
function ext(_path:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L187"
        {
            var _i = ((_path.length) - (1 : go.GoInt) : go.GoInt);
            while (((_i >= (0 : go.GoInt) : Bool) && (_path[(_i : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L188"
                if (_path[(_i : go.GoInt)] == ((46 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L189"
                    return (_path.__slice__(_i) : go.GoString).__copy__();
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L192"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
