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
function _tooLarge(_x:go.GoInt):Bool {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L353"
        return ((_x > (1000000 : go.GoInt) : Bool) || (_x < (-1000000 : go.GoInt) : Bool) : Bool);
    }
