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
function _lookupStaticAddr(_addr:go.GoString):go.Slice<go.GoString> {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L150"
            go._internal.net.Net__hosts._hosts.lock();
            {
                final __f__ = go._internal.net.Net__hosts._hosts.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L152"
            go._internal.net.Net__readhosts._readHosts();
            _addr = go._internal.net.Net__parseliteralip._parseLiteralIP(_addr?.__copy__())?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L154"
            if (_addr == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L155"
                {
                    final __ret__:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L157"
            if ((go._internal.net.Net__hosts._hosts._byAddr.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L158"
                {
                    var __tmp__ = (go._internal.net.Net__hosts._hosts._byAddr != null && go._internal.net.Net__hosts._hosts._byAddr.__exists__(_addr?.__copy__()) ? { _0 : go._internal.net.Net__hosts._hosts._byAddr[_addr?.__copy__()], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), _hosts:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        var _hostsCp = (new go.Slice<go.GoString>((_hosts.length : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L160"
                        _hostsCp.__copyTo__(_hosts);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L161"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return _hostsCp;
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L164"
            {
                final __ret__:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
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
                return (null : go.Slice<go.GoString>);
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
                return (null : go.Slice<go.GoString>);
            };
        };
    }
