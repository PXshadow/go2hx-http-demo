package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function trimFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L832"
        return go._internal.bytes.Bytes_trimrightfunc.trimRightFunc(go._internal.bytes.Bytes_trimleftfunc.trimLeftFunc(_s, _f), _f);
    }
