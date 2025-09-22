package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function _dropCR(_data:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L338"
        if ((((_data.length) > (0 : go.GoInt) : Bool) && (_data[((_data.length) - (1 : go.GoInt) : go.GoInt)] == (13 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L339"
            return (_data.__slice__((0 : go.GoInt), ((_data.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L341"
        return _data;
    }
