package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
function _lastSlash(_s:go.GoString):go.GoInt {
        var _i = ((_s.length) - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L141"
        while (((_i >= (0 : go.GoInt) : Bool) && (_s[(_i : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L142"
            _i--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L144"
        return _i;
    }
