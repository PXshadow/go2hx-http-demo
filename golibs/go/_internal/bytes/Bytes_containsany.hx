package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function containsAny(_b:go.Slice<go.GoUInt8>, _chars:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L81"
        return (go._internal.bytes.Bytes_indexany.indexAny(_b, _chars?.__copy__()) >= (0 : go.GoInt) : Bool);
    }
