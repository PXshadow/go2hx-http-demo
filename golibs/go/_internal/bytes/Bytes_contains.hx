package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function contains(_b:go.Slice<go.GoUInt8>, _subslice:go.Slice<go.GoUInt8>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L76"
        return go._internal.bytes.Bytes_index.index(_b, _subslice) != ((-1 : go.GoInt));
    }
