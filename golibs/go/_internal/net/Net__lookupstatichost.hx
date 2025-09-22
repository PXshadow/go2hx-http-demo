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
function _lookupStaticHost(_host:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.GoString; } {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L130"
            go._internal.net.Net__hosts._hosts.lock();
            {
                final __f__ = go._internal.net.Net__hosts._hosts.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L132"
            go._internal.net.Net__readhosts._readHosts();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L133"
            if ((go._internal.net.Net__hosts._hosts._byName.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L134"
                if (go._internal.net.Net__hasuppercase._hasUpperCase(_host?.__copy__())) {
                    var _lowerHost = (_host : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L136"
                    go._internal.net.Net__lowerasciibytes._lowerASCIIBytes(_lowerHost);
                    _host = (_lowerHost : go.GoString)?.__copy__();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L139"
                {
                    var __tmp__ = (go._internal.net.Net__hosts._hosts._byName != null && go._internal.net.Net__hosts._hosts._byName.__exists__(go._internal.net.Net__absdomainname._absDomainName(_host?.__copy__())?.__copy__()) ? { _0 : go._internal.net.Net__hosts._hosts._byName[go._internal.net.Net__absdomainname._absDomainName(_host?.__copy__())?.__copy__()], _1 : true } : { _0 : ({} : go._internal.net.Net_t_byname.T_byName), _1 : false }), _byName:go._internal.net.Net_t_byname.T_byName = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        var _ipsCp = (new go.Slice<go.GoString>((_byName._addrs.length : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L141"
                        _ipsCp.__copyTo__(_byName._addrs);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L142"
                        {
                            final __ret__:{ var _0 : go.Slice<go.GoString>; var _1 : go.GoString; } = { _0 : _ipsCp, _1 : _byName._canonicalName?.__copy__() };
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L145"
            {
                final __ret__:{ var _0 : go.Slice<go.GoString>; var _1 : go.GoString; } = { _0 : (null : go.Slice<go.GoString>), _1 : (go.Go.str() : go.GoString)?.__copy__() };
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
                return { _0 : (null : go.Slice<go.GoString>), _1 : ("" : go.GoString) };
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
                return { _0 : (null : go.Slice<go.GoString>), _1 : ("" : go.GoString) };
            };
        };
    }
