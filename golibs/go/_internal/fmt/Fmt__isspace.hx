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
function _isSpace(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L281"
        if ((_r >= (65536 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L282"
            return false;
        };
        var _rx = (_r : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L285"
        if (go._internal.fmt.Fmt__space._space != null) for (__0 => _rng in go._internal.fmt.Fmt__space._space) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L286"
            if ((_rx < _rng[(0 : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L287"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L289"
            if ((_rx <= _rng[(1 : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L290"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L293"
        return false;
    }
