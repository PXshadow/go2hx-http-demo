package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function _indexBytePortable(_s:go.Slice<go.GoUInt8>, _c:go.GoUInt8):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L100"
        if (_s != null) for (_i => _b in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L101"
            if (_b == (_c)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L102"
                return _i;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L105"
        return (-1 : go.GoInt);
    }
