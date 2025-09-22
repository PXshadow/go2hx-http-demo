package go._internal.internal.safefilepath;
import go._internal.errors.Errors;
function _fromFS(_path:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/safefilepath/path_other.go#L12"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/safefilepath/path_other.go#L13"
            if ((((_path.length) > (0 : go.GoInt) : Bool) && (_path[(0 : go.GoInt)] == (35 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/safefilepath/path_other.go#L14"
                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.internal.safefilepath.Safefilepath__errinvalidpath._errInvalidPath };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/safefilepath/path_other.go#L17"
        if (_path != null) for (_i => _ in _path) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/safefilepath/path_other.go#L18"
            if (_path[(_i : go.GoInt)] == ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/safefilepath/path_other.go#L19"
                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.internal.safefilepath.Safefilepath__errinvalidpath._errInvalidPath };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/safefilepath/path_other.go#L22"
        return { _0 : _path?.__copy__(), _1 : (null : go.Error) };
    }
