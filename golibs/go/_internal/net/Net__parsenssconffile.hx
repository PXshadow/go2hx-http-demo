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
function _parseNSSConfFile(_file:go.GoString):go.Ref<go._internal.net.Net_t_nssconf.T_nssConf> {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var __tmp__ = go._internal.net.Net__open._open(_file?.__copy__()), _f:go.Ref<go._internal.net.Net_t_file.T_file> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L151"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L152"
                return (go.Go.setRef(({ _err : _err } : go._internal.net.Net_t_nssconf.T_nssConf), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_nssconfdott_nssconf.__type__godot_internaldotnetdotNet_t_nssconfdotT_nssConf })) : go.Ref<go._internal.net.Net_t_nssconf.T_nssConf>);
            };
            {
                final __f__ = _f._close;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var __tmp__ = _f._stat(), _mtime:go._internal.time.Time_time.Time = __tmp__._0, __3:go.GoInt64 = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L156"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L157"
                {
                    final __ret__:go.Ref<go._internal.net.Net_t_nssconf.T_nssConf> = (go.Go.setRef(({ _err : _err } : go._internal.net.Net_t_nssconf.T_nssConf), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_nssconfdott_nssconf.__type__godot_internaldotnetdotNet_t_nssconfdotT_nssConf })) : go.Ref<go._internal.net.Net_t_nssconf.T_nssConf>);
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _conf = go._internal.net.Net__parsenssconf._parseNSSConf(_f);
            (@:checkr _conf ?? throw "null pointer dereference")._mtime = _mtime?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L162"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return _conf;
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
                return (null : go.Ref<go._internal.net.Net_t_nssconf.T_nssConf>);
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
                return (null : go.Ref<go._internal.net.Net_t_nssconf.T_nssConf>);
            };
        };
    }
