package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function trimSuffix(_s:go.Slice<go.GoUInt8>, _suffix:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L847"
        if (go._internal.bytes.Bytes_hassuffix.hasSuffix(_s, _suffix)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L848"
            return (_s.__slice__(0, ((_s.length) - (_suffix.length) : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L850"
        return _s;
    }
