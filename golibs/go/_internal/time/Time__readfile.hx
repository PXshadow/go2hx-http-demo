package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _readFile(_name:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var __tmp__ = go._internal.time.Time__open._open(_name?.__copy__()), _f:go.GoUIntptr = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L575"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L576"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            {
                var _a0 = _f;
                final __f__ = go._internal.time.Time__closefd._closefd;
                __deferstack__.unshift({ ran : false, f : () -> __f__(_a0) });
            };
            var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4096, 4096).__setNumber32__(), _ret:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>), _n:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L584"
            while (true) {
                {
                    var __tmp__ = go._internal.time.Time__read._read(_f, (_buf.__slice__(0) : go.Slice<go.GoUInt8>));
                    _n = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L586"
                if ((_n > (0 : go.GoInt) : Bool)) {
                    _ret = (_ret.__append__(...((_buf.__slice__(0, _n) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L589"
                if (((_n == (0 : go.GoInt)) || (_err != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L590"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L592"
                if (((_ret.length) > (10485760 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L593"
                    {
                        final __ret__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go.Go.asInterface((_name : go._internal.time.Time_t_filesizeerror.T_fileSizeError), _internal.gotype.Gotype___type__godot_internaldottimedottime_t_filesizeerrordott_filesizeerror.__type__godot_internaldottimedotTime_t_filesizeerrordotT_fileSizeError) };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L596"
            {
                final __ret__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : _ret, _1 : _err };
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
            };
        };
    }
