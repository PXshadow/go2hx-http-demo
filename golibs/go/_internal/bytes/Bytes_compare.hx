package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function compare(_a:go.Slice<go.GoUInt8>, _b:go.Slice<go.GoUInt8>):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L27"
        return go._internal.internal.bytealg.Bytealg_compare.compare(_a, _b);
    }
