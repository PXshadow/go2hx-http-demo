package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _tzruleTime(_year:go.GoInt, _r:go._internal.time.Time_t_rule.T_rule, _off:go.GoInt):go.GoInt {
        var _s:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L562"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _r._kind;
                    if (__value__ == ((0 : go._internal.time.Time_t_rulekind.T_ruleKind))) {
                        _s = (((_r._day - (1 : go.GoInt) : go.GoInt)) * (86400 : go.GoInt) : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L565"
                        if ((go._internal.time.Time__isleap._isLeap(_year) && (_r._day >= (60 : go.GoInt) : Bool) : Bool)) {
                            _s = (_s + ((86400 : go.GoInt)) : go.GoInt);
                        };
                        break;
                    } else if (__value__ == ((1 : go._internal.time.Time_t_rulekind.T_ruleKind))) {
                        _s = (_r._day * (86400 : go.GoInt) : go.GoInt);
                        break;
                    } else if (__value__ == ((2 : go._internal.time.Time_t_rulekind.T_ruleKind))) {
                        var _m1 = ((((_r._mon + (9 : go.GoInt) : go.GoInt)) % (12 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt);
                        var _yy0 = (_year : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L574"
                        if ((_r._mon <= (2 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L575"
                            _yy0--;
                        };
                        var _yy1 = (_yy0 / (100 : go.GoInt) : go.GoInt);
                        var _yy2 = (_yy0 % (100 : go.GoInt) : go.GoInt);
                        var _dow = ((((((((((((26 : go.GoInt) * _m1 : go.GoInt) - (2 : go.GoInt) : go.GoInt)) / (10 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt) + _yy2 : go.GoInt) + (_yy2 / (4 : go.GoInt) : go.GoInt) : go.GoInt) + (_yy1 / (4 : go.GoInt) : go.GoInt) : go.GoInt) - ((2 : go.GoInt) * _yy1 : go.GoInt) : go.GoInt)) % (7 : go.GoInt) : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L580"
                        if ((_dow < (0 : go.GoInt) : Bool)) {
                            _dow = (_dow + ((7 : go.GoInt)) : go.GoInt);
                        };
                        var _d = (_r._day - _dow : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L586"
                        if ((_d < (0 : go.GoInt) : Bool)) {
                            _d = (_d + ((7 : go.GoInt)) : go.GoInt);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L589"
                        {
                            var _i = (1 : go.GoInt);
                            while ((_i < _r._week : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L590"
                                if (((_d + (7 : go.GoInt) : go.GoInt) >= go._internal.time.Time__daysin._daysIn((_r._mon : go._internal.time.Time_month.Month), _year) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L591"
                                    break;
                                };
_d = (_d + ((7 : go.GoInt)) : go.GoInt);
                                _i++;
                            };
                        };
                        _d = (_d + ((go._internal.time.Time__daysbefore._daysBefore[(_r._mon - (1 : go.GoInt) : go.GoInt)] : go.GoInt)) : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L596"
                        if ((go._internal.time.Time__isleap._isLeap(_year) && (_r._mon > (2 : go.GoInt) : Bool) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L597"
                            _d++;
                        };
                        _s = (_d * (86400 : go.GoInt) : go.GoInt);
                        break;
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L602"
        return ((_s + _r._time : go.GoInt) - _off : go.GoInt);
    }
