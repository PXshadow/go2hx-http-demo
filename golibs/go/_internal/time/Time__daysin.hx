package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _daysIn(_m:go._internal.time.Time_month.Month, _year:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1059"
        if (((_m == (2 : go._internal.time.Time_month.Month)) && go._internal.time.Time__isleap._isLeap(_year) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1060"
            return (29 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1062"
        return ((go._internal.time.Time__daysbefore._daysBefore[(_m : go.GoInt)] - go._internal.time.Time__daysbefore._daysBefore[((_m - (1 : go._internal.time.Time_month.Month) : go._internal.time.Time_month.Month) : go.GoInt)] : go.GoInt32) : go.GoInt);
    }
