package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _daysSinceEpoch(_year:go.GoInt):go.GoUInt64 {
        var _y = (((_year : go.GoInt64) - (-292277022399i64 : go.GoInt64) : go.GoInt64) : go.GoUInt64);
        var _n = (_y / (400i64 : go.GoUInt64) : go.GoUInt64);
        _y = (_y - (((400i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        var _d = ((146097i64 : go.GoUInt64) * _n : go.GoUInt64);
        _n = (_y / (100i64 : go.GoUInt64) : go.GoUInt64);
        _y = (_y - (((100i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        _d = (_d + (((36524i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        _n = (_y / (4i64 : go.GoUInt64) : go.GoUInt64);
        _y = (_y - (((4i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        _d = (_d + (((1461i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        _n = _y;
        _d = (_d + (((365i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1090"
        return _d;
    }
