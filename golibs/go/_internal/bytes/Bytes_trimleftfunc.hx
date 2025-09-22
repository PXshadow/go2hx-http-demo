package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function trimLeftFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool):go.Slice<go.GoUInt8> {
        var _i = (go._internal.bytes.Bytes__indexfunc._indexFunc(_s, _f, false) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L810"
        if (_i == ((-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L811"
            return (null : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L813"
        return (_s.__slice__(_i) : go.Slice<go.GoUInt8>);
    }
