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
function _hasX(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L765"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L766"
                if (((_s[(_i : go.GoInt)] == (120 : go.GoUInt8)) || (_s[(_i : go.GoInt)] == (88 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L767"
                    return true;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L770"
        return false;
    }
