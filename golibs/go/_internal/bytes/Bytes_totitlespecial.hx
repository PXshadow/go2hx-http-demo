package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function toTitleSpecial(_c:go._internal.unicode.Unicode_specialcase.SpecialCase, _s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L727"
        return go._internal.bytes.Bytes_map_.map_(_c.toTitle, _s);
    }
