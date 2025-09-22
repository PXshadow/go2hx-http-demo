package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _fmtInt(_buf:go.Slice<go.GoUInt8>, _v:go.GoUInt64):go.GoInt {
        var _w = (_buf.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L745"
        if (_v == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L746"
            _w--;
            _buf[(_w : go.GoInt)] = (48 : go.GoUInt8);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L749"
            while ((_v > (0i64 : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L750"
                _w--;
                _buf[(_w : go.GoInt)] = (((_v % (10i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8);
                _v = (_v / ((10i64 : go.GoUInt64)) : go.GoUInt64);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L755"
        return _w;
    }
