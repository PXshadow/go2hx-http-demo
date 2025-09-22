package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function _lastIndexFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool, _truth:Bool):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L890"
        {
            var _i = (_s.length : go.GoInt);
            while ((_i > (0 : go.GoInt) : Bool)) {
                var __tv0 = (_s[(_i - (1 : go.GoInt) : go.GoInt)] : go.GoInt32), __tv1 = (1 : go.GoInt);
var _size = __tv1, _r = __tv0;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L892"
                if ((_r >= (128 : go.GoInt32) : Bool)) {
                    {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decodelastrune.decodeLastRune((_s.__slice__((0 : go.GoInt), _i) : go.Slice<go.GoUInt8>));
                        _r = @:tmpset0 __tmp__._0;
                        _size = @:tmpset0 __tmp__._1;
                    };
                };
                _i = (_i - (_size) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L896"
                if (_f(_r) == (_truth)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L897"
                    return _i;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L900"
        return (-1 : go.GoInt);
    }
