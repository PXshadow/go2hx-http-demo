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
@:keep @:allow(go._internal.net.Net.T_nsswitchConfig_asInterface) class T_nsswitchConfig_static_extension {
    @:keep
    @:tdfield
    static public function _releaseSema( _conf:go.Ref<go._internal.net.Net_t_nsswitchconfig.T_nsswitchConfig>):Void {
        @:recv var _conf:go.Ref<go._internal.net.Net_t_nsswitchconfig.T_nsswitchConfig> = _conf;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L92"
        (@:checkr _conf ?? throw "null pointer dereference")._ch.__get__();
    }
    @:keep
    @:tdfield
    static public function _tryAcquireSema( _conf:go.Ref<go._internal.net.Net_t_nsswitchconfig.T_nsswitchConfig>):Bool {
        @:recv var _conf:go.Ref<go._internal.net.Net_t_nsswitchconfig.T_nsswitchConfig> = _conf;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L83"
        {
            {
                var __select__ = true;
                var __c__0 = (@:checkr _conf ?? throw "null pointer dereference")._ch;
                while (__select__) {
                    if ((@:checkr _conf ?? throw "null pointer dereference")._ch != null && __c__0.__isSend__(true)) {
                        __select__ = false;
                        {
                            __c__0.__send__(({  } : go._internal.net.Net_t__struct_21.T__struct_21));
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L85"
                                return true;
                            };
                        };
                    } else {
                        __select__ = false;
                        {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L87"
                            return false;
                        };
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
            };
            return false;
        };
    }
    @:keep
    @:tdfield
    static public function _acquireSema( _conf:go.Ref<go._internal.net.Net_t_nsswitchconfig.T_nsswitchConfig>):Void {
        @:recv var _conf:go.Ref<go._internal.net.Net_t_nsswitchconfig.T_nsswitchConfig> = _conf;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L79"
        (@:checkr _conf ?? throw "null pointer dereference")._ch.__send__(({  } : go._internal.net.Net_t__struct_21.T__struct_21));
    }
    @:keep
    @:tdfield
    static public function _tryUpdate( _conf:go.Ref<go._internal.net.Net_t_nsswitchconfig.T_nsswitchConfig>):Void {
        @:recv var _conf:go.Ref<go._internal.net.Net_t_nsswitchconfig.T_nsswitchConfig> = _conf;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L50"
            (@:checkr _conf ?? throw "null pointer dereference")._initOnce.do_(_conf._init);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L53"
            if (!_conf._tryAcquireSema()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L54"
                return;
            };
            {
                final __f__ = _conf._releaseSema;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _now = (go._internal.time.Time_now.now()?.__copy__() : go._internal.time.Time_time.Time);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L59"
            if ((@:checkr _conf ?? throw "null pointer dereference")._lastChecked.after(_now.add((-5000000000i64 : go._internal.time.Time_duration.Duration))?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L60"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return;
                };
            };
            (@:checkr _conf ?? throw "null pointer dereference")._lastChecked = _now?.__copy__();
            var _mtime:go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L65"
            {
                var __tmp__ = go._internal.os.Os_stat.stat(("/etc/nsswitch.conf" : go.GoString)), _fi:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err == null) {
                    _mtime = _fi.modTime()?.__copy__();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L68"
            if (_mtime.equal((@:checkr (@:checkr _conf ?? throw "null pointer dereference")._nssConf ?? throw "null pointer dereference")._mtime?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L69"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return;
                };
            };
            var _nssConf = go._internal.net.Net__parsenssconffile._parseNSSConfFile(("/etc/nsswitch.conf" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L73"
            (@:checkr _conf ?? throw "null pointer dereference")._mu.lock();
            (@:checkr _conf ?? throw "null pointer dereference")._nssConf = _nssConf;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L75"
            (@:checkr _conf ?? throw "null pointer dereference")._mu.unlock();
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
    static public function _init( _conf:go.Ref<go._internal.net.Net_t_nsswitchconfig.T_nsswitchConfig>):Void {
        @:recv var _conf:go.Ref<go._internal.net.Net_t_nsswitchconfig.T_nsswitchConfig> = _conf;
        (@:checkr _conf ?? throw "null pointer dereference")._nssConf = go._internal.net.Net__parsenssconffile._parseNSSConfFile(("/etc/nsswitch.conf" : go.GoString));
        (@:checkr _conf ?? throw "null pointer dereference")._lastChecked = go._internal.time.Time_now.now()?.__copy__();
        (@:checkr _conf ?? throw "null pointer dereference")._ch = (new go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>((1 : go.GoInt).toBasic(), () -> ({  } : go._internal.net.Net_t__struct_21.T__struct_21)) : go.Chan<go._internal.net.Net_t__struct_21.T__struct_21>);
    }
}
