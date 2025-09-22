package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function hasSuffix(_s:go.Slice<go.GoUInt8>, _suffix:go.Slice<go.GoUInt8>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L567"
        return (((_s.length) >= (_suffix.length) : Bool) && go._internal.bytes.Bytes_equal.equal((_s.__slice__(((_s.length) - (_suffix.length) : go.GoInt)) : go.Slice<go.GoUInt8>), _suffix) : Bool);
    }
