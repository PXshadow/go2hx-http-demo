package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.time.Time.Month_asInterface) class Month_static_extension {
    @:keep
    @:tdfield
    static public function string( _m:go._internal.time.Time_month.Month):go.GoString {
        @:recv var _m:go._internal.time.Time_month.Month = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L322"
        if ((((1 : go._internal.time.Time_month.Month) <= _m : Bool) && (_m <= (12 : go._internal.time.Time_month.Month) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L323"
            return go._internal.time.Time__longmonthnames._longMonthNames[((_m - (1 : go._internal.time.Time_month.Month) : go._internal.time.Time_month.Month) : go.GoInt)]?.__copy__();
        };
        var _buf = (new go.Slice<go.GoUInt8>((20 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _n = (go._internal.time.Time__fmtint._fmtInt(_buf, (_m : go.GoUInt64)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L327"
        return ((("%!Month(" : go.GoString) + ((_buf.__slice__(_n) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__() : go.GoString) + (")" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
}
