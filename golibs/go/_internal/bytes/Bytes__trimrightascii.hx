package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function _trimRightASCII(_s:go.Slice<go.GoUInt8>, _as:go.Ref<go._internal.bytes.Bytes_t_asciiset.T_asciiSet>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1047"
        while (((_s.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1048"
            if (!_as._contains(_s[((_s.length) - (1 : go.GoInt) : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1049"
                break;
            };
            _s = (_s.__slice__(0, ((_s.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1053"
        return _s;
    }
