package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function fixedZone(_name:go.GoString, _offset:go.GoInt):go.Ref<go._internal.time.Time_location.Location> {
        {};
        {};
        var _hour = ((_offset / (60 : go.GoInt) : go.GoInt) / (60 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L114"
        if ((((_name == ((go.Go.str() : go.GoString)) && ((-12 : go.GoInt) <= _hour : Bool) : Bool) && (_hour <= (14 : go.GoInt) : Bool) : Bool) && (((_hour * (60 : go.GoInt) : go.GoInt) * (60 : go.GoInt) : go.GoInt) == _offset) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L115"
            go._internal.time.Time__unnamedfixedzonesonce._unnamedFixedZonesOnce.do_(function():Void {
                go._internal.time.Time__unnamedfixedzones._unnamedFixedZones = (new go.Slice<go.Ref<go._internal.time.Time_location.Location>>((27 : go.GoInt).toBasic(), 0) : go.Slice<go.Ref<go._internal.time.Time_location.Location>>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L117"
                {
                    var _hr = (-12 : go.GoInt);
                    while ((_hr <= (14 : go.GoInt) : Bool)) {
                        go._internal.time.Time__unnamedfixedzones._unnamedFixedZones[(_hr + (12 : go.GoInt) : go.GoInt)] = go._internal.time.Time__fixedzone._fixedZone((go.Go.str() : go.GoString).__copy__(), ((_hr * (60 : go.GoInt) : go.GoInt) * (60 : go.GoInt) : go.GoInt));
                        _hr++;
                    };
                };
            });
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L121"
            return go._internal.time.Time__unnamedfixedzones._unnamedFixedZones[(_hour + (12 : go.GoInt) : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L123"
        return go._internal.time.Time__fixedzone._fixedZone(_name?.__copy__(), _offset);
    }
