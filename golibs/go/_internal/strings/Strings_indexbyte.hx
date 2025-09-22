package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function indexByte(_s:go.GoString, _c:go.GoUInt8):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L118"
        return go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_s?.__copy__(), _c);
    }
