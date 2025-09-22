package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _byteString(_p:go.Slice<go.GoUInt8>):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L102"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_p.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L103"
                if (_p[(_i : go.GoInt)] == ((0 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L104"
                    return ((_p.__slice__((0 : go.GoInt), _i) : go.Slice<go.GoUInt8>) : go.GoString).__copy__();
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L107"
        return (_p : go.GoString)?.__copy__();
    }
