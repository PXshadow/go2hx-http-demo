package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function _explode(_s:go.Slice<go.GoUInt8>, _n:go.GoInt):go.Slice<go.Slice<go.GoUInt8>> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L33"
        if (((_n <= (0 : go.GoInt) : Bool) || (_n > (_s.length) : Bool) : Bool)) {
            _n = (_s.length);
        };
        var _a = (new go.Slice<go.Slice<go.GoUInt8>>((_n : go.GoInt).toBasic(), 0) : go.Slice<go.Slice<go.GoUInt8>>);
        var _size:go.GoInt = (0 : go.GoInt);
        var _na = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L39"
        while (((_s.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L40"
            if (((_na + (1 : go.GoInt) : go.GoInt) >= _n : Bool)) {
                _a[(_na : go.GoInt)] = _s;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L42"
                _na++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L43"
                break;
            };
            {
                var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(_s);
                _size = @:tmpset0 __tmp__._1;
            };
            _a[(_na : go.GoInt)] = (_s.__slice__((0 : go.GoInt), _size, _size) : go.Slice<go.GoUInt8>);
            _s = (_s.__slice__(_size) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L48"
            _na++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L50"
        return (_a.__slice__((0 : go.GoInt), _na) : go.Slice<go.Slice<go.GoUInt8>>);
    }
