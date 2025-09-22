package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _indexFunc(_s:go.GoString, _f:go.GoInt32 -> Bool, _truth:Bool):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L844"
        if (_s != null) for (_i => _r in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L845"
            if (_f(_r) == (_truth)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L846"
                return _i;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L849"
        return (-1 : go.GoInt);
    }
