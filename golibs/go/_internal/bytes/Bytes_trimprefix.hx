package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function trimPrefix(_s:go.Slice<go.GoUInt8>, _prefix:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L838"
        if (go._internal.bytes.Bytes_hasprefix.hasPrefix(_s, _prefix)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L839"
            return (_s.__slice__((_prefix.length)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L841"
        return _s;
    }
