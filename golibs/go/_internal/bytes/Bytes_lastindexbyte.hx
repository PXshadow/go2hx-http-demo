package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function lastIndexByte(_s:go.Slice<go.GoUInt8>, _c:go.GoUInt8):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L147"
        {
            var _i = ((_s.length) - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L148"
                if (_s[(_i : go.GoInt)] == (_c)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L149"
                    return _i;
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L152"
        return (-1 : go.GoInt);
    }
