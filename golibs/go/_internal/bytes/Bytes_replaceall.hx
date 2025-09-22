package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function replaceAll(_s:go.Slice<go.GoUInt8>, _old:go.Slice<go.GoUInt8>, _new_:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1172"
        return go._internal.bytes.Bytes_replace.replace(_s, _old, _new_, (-1 : go.GoInt));
    }
