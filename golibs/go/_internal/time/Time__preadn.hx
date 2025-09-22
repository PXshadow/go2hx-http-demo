package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _preadn(_fd:go.GoUIntptr, _buf:go.Slice<go.GoUInt8>, _off:go.GoInt):go.Error {
        var _whence = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L45"
        if ((_off < (0 : go.GoInt) : Bool)) {
            _whence = (2 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L48"
        {
            var __tmp__ = go._internal.syscall.Syscall_seek.seek((_fd : go.GoInt), (_off : go.GoInt64), _whence), __1:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L49"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L51"
        while (((_buf.length) > (0 : go.GoInt) : Bool)) {
            var __tmp__ = go._internal.syscall.Syscall_read.read((_fd : go.GoInt), _buf), _m:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L53"
            if ((_m <= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L54"
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L55"
                    return go._internal.errors.Errors_new_.new_(("short read" : go.GoString));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L57"
                return _err;
            };
            _buf = (_buf.__slice__(_m) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L61"
        return (null : go.Error);
    }
