package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function date(_year:go.GoInt, _month:go._internal.time.Time_month.Month, _day:go.GoInt, _hour:go.GoInt, _min:go.GoInt, _sec:go.GoInt, _nsec:go.GoInt, _loc:go.Ref<go._internal.time.Time_location.Location>):go._internal.time.Time_time.Time {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1468"
        if (({
            final value = _loc;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1469"
            throw new go.AnyInterface(("time: missing Location in call to Date" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _m = ((_month : go.GoInt) - (1 : go.GoInt) : go.GoInt);
        {
            var __tmp__ = go._internal.time.Time__norm._norm(_year, _m, (12 : go.GoInt));
            _year = @:tmpset0 __tmp__._0;
            _m = @:tmpset0 __tmp__._1;
        };
        _month = ((_m : go._internal.time.Time_month.Month) + (1 : go._internal.time.Time_month.Month) : go._internal.time.Time_month.Month);
        {
            var __tmp__ = go._internal.time.Time__norm._norm(_sec, _nsec, (1000000000 : go.GoInt));
            _sec = @:tmpset0 __tmp__._0;
            _nsec = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.time.Time__norm._norm(_min, _sec, (60 : go.GoInt));
            _min = @:tmpset0 __tmp__._0;
            _sec = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.time.Time__norm._norm(_hour, _min, (60 : go.GoInt));
            _hour = @:tmpset0 __tmp__._0;
            _min = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = go._internal.time.Time__norm._norm(_day, _hour, (24 : go.GoInt));
            _day = @:tmpset0 __tmp__._0;
            _hour = @:tmpset0 __tmp__._1;
        };
        var _d = (go._internal.time.Time__dayssinceepoch._daysSinceEpoch(_year) : go.GoUInt64);
        _d = (_d + ((go._internal.time.Time__daysbefore._daysBefore[((_month - (1 : go._internal.time.Time_month.Month) : go._internal.time.Time_month.Month) : go.GoInt)] : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1488"
        if ((go._internal.time.Time__isleap._isLeap(_year) && (_month >= (3 : go._internal.time.Time_month.Month) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1489"
            _d++;
        };
        _d = (_d + (((_day - (1 : go.GoInt) : go.GoInt) : go.GoUInt64)) : go.GoUInt64);
        var _abs = (_d * (86400i64 : go.GoUInt64) : go.GoUInt64);
        _abs = (_abs + (((((_hour * (3600 : go.GoInt) : go.GoInt) + (_min * (60 : go.GoInt) : go.GoInt) : go.GoInt) + _sec : go.GoInt) : go.GoUInt64)) : go.GoUInt64);
        var _unix = ((_abs : go.GoInt64) + (-9223372028715321600i64 : go.GoInt64) : go.GoInt64);
        var __tmp__ = _loc._lookup(_unix), __1:go.GoString = __tmp__._0, _offset:go.GoInt = __tmp__._1, _start:go.GoInt64 = __tmp__._2, _end:go.GoInt64 = __tmp__._3, __2:Bool = __tmp__._4;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1506"
        if (_offset != ((0 : go.GoInt))) {
            var _utc = (_unix - (_offset : go.GoInt64) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1510"
            if (((_utc < _start : Bool) || (_utc >= _end : Bool) : Bool)) {
                {
                    var __tmp__ = _loc._lookup(_utc);
                    _offset = @:tmpset0 __tmp__._1;
                };
            };
            _unix = (_unix - ((_offset : go.GoInt64)) : go.GoInt64);
        };
        var _t = (go._internal.time.Time__unixtime._unixTime(_unix, (_nsec : go.GoInt32))?.__copy__() : go._internal.time.Time_time.Time);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1517"
        _t._setLoc(_loc);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1518"
        return _t?.__copy__();
    }
