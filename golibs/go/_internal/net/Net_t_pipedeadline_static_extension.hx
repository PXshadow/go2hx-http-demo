package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.net.Net.T_pipeDeadline_asInterface) class T_pipeDeadline_static_extension {
    @:keep
    @:tdfield
    static public function _wait( _d:go.Ref<go._internal.net.Net_t_pipedeadline.T_pipeDeadline>):go.Chan<go._internal.net.Net_t__struct_21.T__struct_21> {
        @:recv var _d:go.Ref<go._internal.net.Net_t_pipedeadline.T_pipeDeadline> = _d;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L68"
            (@:checkr _d ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _d ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L70"
            {
                final __ret__:go.Chan<go._internal.net.Net_t__struct_21.T__struct_21> = (@:checkr _d ?? throw "null pointer dereference")._cancel;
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
                return (null : go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>);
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
                return (null : go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _set( _d:go.Ref<go._internal.net.Net_t_pipedeadline.T_pipeDeadline>, _t:go._internal.time.Time_time.Time):Void {
        @:recv var _d:go.Ref<go._internal.net.Net_t_pipedeadline.T_pipeDeadline> = _d;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L32"
            (@:checkr _d ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _d ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L35"
            if ((({
                final value = (@:checkr _d ?? throw "null pointer dereference")._timer;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && !(@:checkr _d ?? throw "null pointer dereference")._timer.stop() : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L36"
                (@:checkr _d ?? throw "null pointer dereference")._cancel.__get__();
            };
            (@:checkr _d ?? throw "null pointer dereference")._timer = null;
            var _closed = (go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _d ?? throw "null pointer dereference")._cancel) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L42"
            if (_t.isZero()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L43"
                if (_closed) {
                    (@:checkr _d ?? throw "null pointer dereference")._cancel = (new go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>(0, () -> ({  } : go._internal.net.Net_t__struct_21.T__struct_21)) : go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L46"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L50"
            {
                var _dur = (go._internal.time.Time_until.until(_t?.__copy__()) : go._internal.time.Time_duration.Duration);
                if ((_dur > (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L51"
                    if (_closed) {
                        (@:checkr _d ?? throw "null pointer dereference")._cancel = (new go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>(0, () -> ({  } : go._internal.net.Net_t__struct_21.T__struct_21)) : go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>);
                    };
                    (@:checkr _d ?? throw "null pointer dereference")._timer = go._internal.time.Time_afterfunc.afterFunc(_dur, function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L55"
                        if ((@:checkr _d ?? throw "null pointer dereference")._cancel != null) (@:checkr _d ?? throw "null pointer dereference")._cancel.__close__();
                    });
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L57"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L61"
            if (!_closed) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L62"
                if ((@:checkr _d ?? throw "null pointer dereference")._cancel != null) (@:checkr _d ?? throw "null pointer dereference")._cancel.__close__();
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
                return;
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
                return;
            };
        };
    }
}
