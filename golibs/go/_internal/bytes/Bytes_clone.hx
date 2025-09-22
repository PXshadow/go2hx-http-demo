package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function clone(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1366"
        if (_b == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1367"
            return (null : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1369"
        return ((new go.Slice<go.GoUInt8>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoUInt8>).__append__(...(_b : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
