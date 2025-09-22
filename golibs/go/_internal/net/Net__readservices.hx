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
function _readServices():Void {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var __tmp__ = go._internal.net.Net__open._open(("/etc/services" : go.GoString)), _file:go.Ref<go._internal.net.Net_t_file.T_file> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L20"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L21"
                return;
            };
            {
                final __f__ = _file._close;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L25"
            {
                var __tmp__ = _file._readLine(), _line:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
                while (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L27"
                    {
                        var _i = (go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_line.__copy__(), (35 : go.GoUInt8)) : go.GoInt);
                        if ((_i >= (0 : go.GoInt) : Bool)) {
                            _line = (_line.__slice__(0, _i) : go.GoString).__copy__();
                        };
                    };
var _f = go._internal.net.Net__getfields._getFields(_line.__copy__());
//"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L31"
                    if (((_f.length) < (2 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L32"
                        {
                            {
                                var __tmp__ = _file._readLine();
                                _line = @:tmpset0 __tmp__._0?.__copy__();
                                _ok = @:tmpset0 __tmp__._1;
                            };
                            continue;
                        };
                    };
var _portnet = (_f[(1 : go.GoInt)].__copy__() : go.GoString);
var __tmp__ = go._internal.net.Net__dtoi._dtoi(_portnet.__copy__()), _port:go.GoInt = __tmp__._0, _j:go.GoInt = __tmp__._1, _ok:Bool = __tmp__._2;
//"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L36"
                    if ((((!_ok || (_port <= (0 : go.GoInt) : Bool) : Bool) || (_j >= (_portnet.length) : Bool) : Bool) || (_portnet[(_j : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L37"
                        {
                            {
                                var __tmp__ = _file._readLine();
                                _line = @:tmpset0 __tmp__._0?.__copy__();
                                _ok = @:tmpset0 __tmp__._1;
                            };
                            continue;
                        };
                    };
var _netw = ((_portnet.__slice__((_j + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() : go.GoString);
var __tmp__ = (go._internal.net.Net__services._services != null && go._internal.net.Net__services._services.__exists__(_netw.__copy__()) ? { _0 : go._internal.net.Net__services._services[_netw.__copy__()], _1 : true } : { _0 : (null : go.GoMap<go.GoString, go.GoInt>), _1 : false }), _m:go.GoMap<go.GoString, go.GoInt> = __tmp__._0, _ok1:Bool = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L41"
                    if (!_ok1) {
                        _m = (({
                            final x = new go.GoMap.GoStringMap<go.GoInt>();
                            x.__defaultValue__ = () -> (0 : go.GoInt);
                            {};
                            x;
                        } : go.GoMap<go.GoString, go.GoInt>) : go.GoMap<go.GoString, go.GoInt>);
                        go._internal.net.Net__services._services[_netw] = _m;
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L45"
                    {
                        var _i = (0 : go.GoInt);
                        while ((_i < (_f.length) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/port_unix.go#L46"
                            if (_i != ((1 : go.GoInt))) {
                                _m[_f[(_i : go.GoInt)]] = _port;
                            };
                            _i++;
                        };
                    };
                    {
                        var __tmp__ = _file._readLine();
                        _line = @:tmpset0 __tmp__._0?.__copy__();
                        _ok = @:tmpset0 __tmp__._1;
                    };
                };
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
