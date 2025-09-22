package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _absDate(_abs:go.GoUInt64, _full:Bool):{ var _0 : go.GoInt; var _1 : go._internal.time.Time_month.Month; var _2 : go.GoInt; var _3 : go.GoInt; } {
        var _year = (0 : go.GoInt), _month = ((0 : go.GoInt) : go._internal.time.Time_month.Month), _day = (0 : go.GoInt), _yday = (0 : go.GoInt);
        var _d = (_abs / (86400i64 : go.GoUInt64) : go.GoUInt64);
        var _n = (_d / (146097i64 : go.GoUInt64) : go.GoUInt64);
        var _y = ((400i64 : go.GoUInt64) * _n : go.GoUInt64);
        _d = (_d - (((146097i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        _n = (_d / (36524i64 : go.GoUInt64) : go.GoUInt64);
        _n = (_n - ((_n >> (2i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _y = (_y + (((100i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        _d = (_d - (((36524i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        _n = (_d / (1461i64 : go.GoUInt64) : go.GoUInt64);
        _y = (_y + (((4i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        _d = (_d - (((1461i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        _n = (_d / (365i64 : go.GoUInt64) : go.GoUInt64);
        _n = (_n - ((_n >> (2i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _y = (_y + (_n) : go.GoUInt64);
        _d = (_d - (((365i64 : go.GoUInt64) * _n : go.GoUInt64)) : go.GoUInt64);
        _year = (((_y : go.GoInt64) + (-292277022399i64 : go.GoInt64) : go.GoInt64) : go.GoInt);
        _yday = (_d : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1003"
        if (!_full) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1004"
            return { _0 : _year, _1 : _month, _2 : _day, _3 : _yday };
        };
        _day = _yday;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1008"
        if (go._internal.time.Time__isleap._isLeap(_year)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1010"
            if ((_day > (59 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1013"
                _day--;
            } else if (_day == ((59 : go.GoInt))) {
                _month = (2 : go._internal.time.Time_month.Month);
                _day = (29 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1018"
                return { _0 : _year, _1 : _month, _2 : _day, _3 : _yday };
            };
        };
        _month = ((_day / (31 : go.GoInt) : go.GoInt) : go._internal.time.Time_month.Month);
        var _end = (go._internal.time.Time__daysbefore._daysBefore[((_month + (1 : go._internal.time.Time_month.Month) : go._internal.time.Time_month.Month) : go.GoInt)] : go.GoInt);
        var _begin:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1027"
        if ((_day >= _end : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1028"
            _month++;
            _begin = _end;
        } else {
            _begin = (go._internal.time.Time__daysbefore._daysBefore[(_month : go.GoInt)] : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1034"
        _month++;
        _day = ((_day - _begin : go.GoInt) + (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1036"
        return { _0 : _year, _1 : _month, _2 : _day, _3 : _yday };
    }
