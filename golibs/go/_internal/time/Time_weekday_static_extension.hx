package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.time.Time.Weekday_asInterface) class Weekday_static_extension {
    @:keep
    @:tdfield
    static public function string( _d:go._internal.time.Time_weekday.Weekday):go.GoString {
        @:recv var _d:go._internal.time.Time_weekday.Weekday = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L345"
        if ((((0 : go._internal.time.Time_weekday.Weekday) <= _d : Bool) && (_d <= (6 : go._internal.time.Time_weekday.Weekday) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L346"
            return go._internal.time.Time__longdaynames._longDayNames[(_d : go.GoInt)]?.__copy__();
        };
        var _buf = (new go.Slice<go.GoUInt8>((20 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _n = (go._internal.time.Time__fmtint._fmtInt(_buf, (_d : go.GoUInt64)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L350"
        return ((("%!Weekday(" : go.GoString) + ((_buf.__slice__(_n) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__() : go.GoString) + (")" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
}
