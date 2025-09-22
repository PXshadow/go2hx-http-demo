package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function _indexFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool, _truth:Bool):go.GoInt {
        var _start = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L872"
        while ((_start < (_s.length) : Bool)) {
            var _wid = (1 : go.GoInt);
            var _r = (_s[(_start : go.GoInt)] : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L875"
            if ((_r >= (128 : go.GoInt32) : Bool)) {
                {
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_s.__slice__(_start) : go.Slice<go.GoUInt8>));
                    _r = @:tmpset0 __tmp__._0;
                    _wid = @:tmpset0 __tmp__._1;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L878"
            if (_f(_r) == (_truth)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L879"
                return _start;
            };
            _start = (_start + (_wid) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L883"
        return (-1 : go.GoInt);
    }
