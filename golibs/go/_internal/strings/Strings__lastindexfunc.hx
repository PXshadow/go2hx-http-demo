package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _lastIndexFunc(_s:go.GoString, _f:go.GoInt32 -> Bool, _truth:Bool):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L856"
        {
            var _i = (_s.length : go.GoInt);
            while ((_i > (0 : go.GoInt) : Bool)) {
                var __tmp__ = go._internal.unicode.utf8.Utf8_decodelastruneinstring.decodeLastRuneInString((_s.__slice__((0 : go.GoInt), _i) : go.GoString)?.__copy__()), _r:go.GoInt32 = __tmp__._0, _size:go.GoInt = __tmp__._1;
                _i = (_i - (_size) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L859"
                if (_f(_r) == (_truth)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L860"
                    return _i;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L863"
        return (-1 : go.GoInt);
    }
