package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function title(_s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        var _prev = (32 : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L794"
        return go._internal.bytes.Bytes_map_.map_(function(_r:go.GoInt32):go.GoInt32 {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L796"
            if (go._internal.bytes.Bytes__isseparator._isSeparator(_prev)) {
                _prev = _r;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L798"
                return go._internal.unicode.Unicode_totitle.toTitle(_r);
            };
            _prev = _r;
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L801"
            return _r;
        }, _s);
    }
