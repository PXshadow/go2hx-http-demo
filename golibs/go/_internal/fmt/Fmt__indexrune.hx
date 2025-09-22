package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
function _indexRune(_s:go.GoString, _r:go.GoInt32):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L469"
        if (_s != null) for (_i => _c in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L470"
            if (_c == (_r)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L471"
                return _i;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L474"
        return (-1 : go.GoInt);
    }
