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
@:keep @:allow(go._internal.net.Net.T_bufferedPipe_asInterface) class T_bufferedPipe_static_extension {
    @:keep
    @:tdfield
    static public function setWriteDeadline( _p:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe>, _t:go._internal.time.Time_time.Time):Void {
        @:recv var _p:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L341"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            (@:checkr _p ?? throw "null pointer dereference")._wDeadline = _t?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L345"
            (@:checkr _p ?? throw "null pointer dereference")._wCond.broadcast();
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
    @:keep
    @:tdfield
    static public function setReadDeadline( _p:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe>, _t:go._internal.time.Time_time.Time):Void {
        @:recv var _p:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L333"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            (@:checkr _p ?? throw "null pointer dereference")._rDeadline = _t?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L337"
            (@:checkr _p ?? throw "null pointer dereference")._rCond.broadcast();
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
    @:keep
    @:tdfield
    static public function close( _p:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe>):Void {
        @:recv var _p:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L324"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            (@:checkr _p ?? throw "null pointer dereference")._closed = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L328"
            (@:checkr _p ?? throw "null pointer dereference")._rCond.broadcast();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L329"
            (@:checkr _p ?? throw "null pointer dereference")._wCond.broadcast();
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
    @:keep
    @:tdfield
    static public function write( _p:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L298"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L301"
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L302"
                if ((@:checkr _p ?? throw "null pointer dereference")._closed) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L303"
                    {
                        final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(107) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L305"
                if (!(@:checkr _p ?? throw "null pointer dereference")._wDeadline.isZero()) {
                    var _d = (go._internal.time.Time_until.until((@:checkr _p ?? throw "null pointer dereference")._wDeadline?.__copy__()) : go._internal.time.Time_duration.Duration);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L307"
                    if ((_d <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L308"
                        {
                            final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.os.Os_errdeadlineexceeded.errDeadlineExceeded };
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L310"
                    go._internal.time.Time_afterfunc.afterFunc(_d, (@:checkr _p ?? throw "null pointer dereference")._wCond.broadcast);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L312"
                if ((((@:checkr _p ?? throw "null pointer dereference")._buf.length) <= (@:checkr _p ?? throw "null pointer dereference")._softLimit : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L313"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L315"
                (@:checkr _p ?? throw "null pointer dereference")._wCond.wait_();
            };
            (@:checkr _p ?? throw "null pointer dereference")._buf = ((@:checkr _p ?? throw "null pointer dereference")._buf.__append__(...(_b : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L319"
            (@:checkr _p ?? throw "null pointer dereference")._rCond.broadcast();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L320"
            {
                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_b.length), _1 : (null : go.Error) };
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
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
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
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function read( _p:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L271"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L274"
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L275"
                if (((@:checkr _p ?? throw "null pointer dereference")._closed && ((@:checkr _p ?? throw "null pointer dereference")._buf.length == (0 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L276"
                    {
                        final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L278"
                if (!(@:checkr _p ?? throw "null pointer dereference")._rDeadline.isZero()) {
                    var _d = (go._internal.time.Time_until.until((@:checkr _p ?? throw "null pointer dereference")._rDeadline?.__copy__()) : go._internal.time.Time_duration.Duration);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L280"
                    if ((_d <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L281"
                        {
                            final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.os.Os_errdeadlineexceeded.errDeadlineExceeded };
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L283"
                    go._internal.time.Time_afterfunc.afterFunc(_d, (@:checkr _p ?? throw "null pointer dereference")._rCond.broadcast);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L285"
                if ((((@:checkr _p ?? throw "null pointer dereference")._buf.length) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L286"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L288"
                (@:checkr _p ?? throw "null pointer dereference")._rCond.wait_();
            };
            var _n = (_b.__copyTo__((@:checkr _p ?? throw "null pointer dereference")._buf) : go.GoInt);
            (@:checkr _p ?? throw "null pointer dereference")._buf = ((@:checkr _p ?? throw "null pointer dereference")._buf.__slice__(_n) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L293"
            (@:checkr _p ?? throw "null pointer dereference")._wCond.broadcast();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L294"
            {
                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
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
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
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
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
        };
    }
}
