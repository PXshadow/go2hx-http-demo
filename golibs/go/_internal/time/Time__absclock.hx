package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _absClock(_abs:go.GoUInt64):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; } {
        var _hour = (0 : go.GoInt), _min = (0 : go.GoInt), _sec = (0 : go.GoInt);
        _sec = ((_abs % (86400i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt);
        _hour = (_sec / (3600 : go.GoInt) : go.GoInt);
        _sec = (_sec - ((_hour * (3600 : go.GoInt) : go.GoInt)) : go.GoInt);
        _min = (_sec / (60 : go.GoInt) : go.GoInt);
        _sec = (_sec - ((_min * (60 : go.GoInt) : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L578"
        return { _0 : _hour, _1 : _min, _2 : _sec };
    }
