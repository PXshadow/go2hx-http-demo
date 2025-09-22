package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function splitAfter(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):go.Slice<go.Slice<go.GoUInt8>> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L413"
        return go._internal.bytes.Bytes__gensplit._genSplit(_s, _sep, (_sep.length), (-1 : go.GoInt));
    }
