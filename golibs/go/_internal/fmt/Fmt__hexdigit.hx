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
function _hexDigit(_d:go.GoInt32):{ var _0 : go.GoInt; var _1 : Bool; } {
        var _digit = (_d : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L885"
        {
            final __value__ = _digit;
            if (__value__ == ((48 : go.GoInt)) || __value__ == ((49 : go.GoInt)) || __value__ == ((50 : go.GoInt)) || __value__ == ((51 : go.GoInt)) || __value__ == ((52 : go.GoInt)) || __value__ == ((53 : go.GoInt)) || __value__ == ((54 : go.GoInt)) || __value__ == ((55 : go.GoInt)) || __value__ == ((56 : go.GoInt)) || __value__ == ((57 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L887"
                return { _0 : (_digit - (48 : go.GoInt) : go.GoInt), _1 : true };
            } else if (__value__ == ((97 : go.GoInt)) || __value__ == ((98 : go.GoInt)) || __value__ == ((99 : go.GoInt)) || __value__ == ((100 : go.GoInt)) || __value__ == ((101 : go.GoInt)) || __value__ == ((102 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L889"
                return { _0 : (((10 : go.GoInt) + _digit : go.GoInt) - (97 : go.GoInt) : go.GoInt), _1 : true };
            } else if (__value__ == ((65 : go.GoInt)) || __value__ == ((66 : go.GoInt)) || __value__ == ((67 : go.GoInt)) || __value__ == ((68 : go.GoInt)) || __value__ == ((69 : go.GoInt)) || __value__ == ((70 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L891"
                return { _0 : (((10 : go.GoInt) + _digit : go.GoInt) - (65 : go.GoInt) : go.GoInt), _1 : true };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L893"
        return { _0 : (-1 : go.GoInt), _1 : false };
    }
