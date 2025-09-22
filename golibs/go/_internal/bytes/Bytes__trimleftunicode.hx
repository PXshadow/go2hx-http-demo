package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function _trimLeftUnicode(_s:go.Slice<go.GoUInt8>, _cutset:go.GoString):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1007"
        while (((_s.length) > (0 : go.GoInt) : Bool)) {
            var __tv0 = (_s[(0 : go.GoInt)] : go.GoInt32), __tv1 = (1 : go.GoInt);
var _n = __tv1, _r = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1009"
            if ((_r >= (128 : go.GoInt32) : Bool)) {
                {
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(_s);
                    _r = @:tmpset0 __tmp__._0;
                    _n = @:tmpset0 __tmp__._1;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1012"
            if (!go._internal.bytes.Bytes__containsrune._containsRune(_cutset?.__copy__(), _r)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1013"
                break;
            };
            _s = (_s.__slice__(_n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1017"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1019"
            return (null : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1021"
        return _s;
    }
