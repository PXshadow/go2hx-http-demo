package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function loadLocation(_name:go.GoString):{ var _0 : go.Ref<go._internal.time.Time_location.Location>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L663"
        if (((_name == (go.Go.str() : go.GoString)) || (_name == ("UTC" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L664"
            return { _0 : go._internal.time.Time_utc.uTC, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L666"
        if (_name == (("Local" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L667"
            return { _0 : go._internal.time.Time_local.local, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L669"
        if (((go._internal.time.Time__containsdotdot._containsDotDot(_name?.__copy__()) || _name[(0 : go.GoInt)] == ((47 : go.GoUInt8)) : Bool) || (_name[(0 : go.GoInt)] == (92 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L672"
            return { _0 : null, _1 : go._internal.time.Time__errlocation._errLocation };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L674"
        go._internal.time.Time__zoneinfoonce._zoneinfoOnce.do_(function():Void {
            var __tmp__ = go._internal.syscall.Syscall_getenv.getenv(("ZONEINFO" : go.GoString)), _env:go.GoString = __tmp__._0, __1:Bool = __tmp__._1;
            var _env__pointer__ = go.Go.pointer(_env);
            go._internal.time.Time__zoneinfo._zoneinfo = _env__pointer__;
        });
        var _firstErr:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L679"
        if (go._internal.time.Time__zoneinfo._zoneinfo.value != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L680"
            {
                var __tmp__ = go._internal.time.Time__loadtzinfofromdirorzip._loadTzinfoFromDirOrZip(go._internal.time.Time__zoneinfo._zoneinfo.value?.__copy__(), _name?.__copy__()), _zoneData:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L681"
                    {
                        var __tmp__ = go._internal.time.Time_loadlocationfromtzdata.loadLocationFromTZData(_name?.__copy__(), _zoneData), _z:go.Ref<go._internal.time.Time_location.Location> = __tmp__._0, _err:go.Error = __tmp__._1;
                        if (_err == null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L682"
                            return { _0 : _z, _1 : (null : go.Error) };
                        };
                    };
                    _firstErr = _err;
                } else if (({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) != (new go.AnyInterface(go.Go.asInterface((new go.GoUIntptr(2) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno)))) {
                    _firstErr = _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L689"
        {
            var __tmp__ = go._internal.time.Time__loadlocation._loadLocation(_name?.__copy__(), go._internal.time.Time__platformzonesources._platformZoneSources), _z:go.Ref<go._internal.time.Time_location.Location> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L690"
                return { _0 : _z, _1 : (null : go.Error) };
            } else if (_firstErr == null) {
                _firstErr = _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L694"
        return { _0 : null, _1 : _firstErr };
    }
