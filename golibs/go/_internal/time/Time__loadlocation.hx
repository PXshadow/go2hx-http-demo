package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _loadLocation(_name:go.GoString, _sources:go.Slice<go.GoString>):{ var _0 : go.Ref<go._internal.time.Time_location.Location>; var _1 : go.Error; } {
        var _z = (null : go.Ref<go._internal.time.Time_location.Location>), _firstErr = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L530"
        if (_sources != null) for (__1 => _source in _sources) {
            var __tmp__ = go._internal.time.Time__loadtzinfo._loadTzinfo(_name?.__copy__(), _source?.__copy__()), _zoneData:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L532"
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L533"
                {
                    {
                        var __tmp__ = go._internal.time.Time_loadlocationfromtzdata.loadLocationFromTZData(_name?.__copy__(), _zoneData);
                        _z = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    if (_err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L534"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.time.Time_location.Location>; var _1 : go.Error; } = { _0 : _z, _1 : (null : go.Error) };
                            _z = __tmp__._0;
                            _firstErr = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L537"
            if (((_firstErr == null) && (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) != new go.AnyInterface(go.Go.asInterface((new go.GoUIntptr(2) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno))) : Bool)) {
                _firstErr = _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L541"
        if (go._internal.time.Time__loadfromembeddedtzdata._loadFromEmbeddedTZData != null) {
            var __tmp__ = go._internal.time.Time__loadfromembeddedtzdata._loadFromEmbeddedTZData(_name?.__copy__()), _zoneData:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L543"
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L544"
                {
                    {
                        var __tmp__ = go._internal.time.Time_loadlocationfromtzdata.loadLocationFromTZData(_name?.__copy__(), (_zoneData : go.Slice<go.GoUInt8>));
                        _z = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    if (_err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L545"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.time.Time_location.Location>; var _1 : go.Error; } = { _0 : _z, _1 : (null : go.Error) };
                            _z = __tmp__._0;
                            _firstErr = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L548"
            if (((_firstErr == null) && (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) != new go.AnyInterface(go.Go.asInterface((new go.GoUIntptr(2) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno))) : Bool)) {
                _firstErr = _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L552"
        {
            var __tmp__ = go._internal.time.Time__gorootzonesource._gorootZoneSource(go._internal.runtime.Runtime_goroot.gOROOT()?.__copy__()), _source:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                var __tmp__ = go._internal.time.Time__loadtzinfo._loadTzinfo(_name?.__copy__(), _source?.__copy__()), _zoneData:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L554"
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L555"
                    {
                        {
                            var __tmp__ = go._internal.time.Time_loadlocationfromtzdata.loadLocationFromTZData(_name?.__copy__(), _zoneData);
                            _z = @:tmpset0 __tmp__._0;
                            _err = @:tmpset0 __tmp__._1;
                        };
                        if (_err == null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L556"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.time.Time_location.Location>; var _1 : go.Error; } = { _0 : _z, _1 : (null : go.Error) };
                                _z = __tmp__._0;
                                _firstErr = __tmp__._1;
                                __tmp__;
                            };
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L559"
                if (((_firstErr == null) && (({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) != new go.AnyInterface(go.Go.asInterface((new go.GoUIntptr(2) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno))) : Bool)) {
                    _firstErr = _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L563"
        if (_firstErr != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L564"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.time.Time_location.Location>; var _1 : go.Error; } = { _0 : null, _1 : _firstErr };
                _z = __tmp__._0;
                _firstErr = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L566"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.time.Time_location.Location>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.errors.Errors_new_.new_((("unknown time zone " : go.GoString) + _name?.__copy__() : go.GoString)?.__copy__()) };
            _z = __tmp__._0;
            _firstErr = __tmp__._1;
            __tmp__;
        };
    }
