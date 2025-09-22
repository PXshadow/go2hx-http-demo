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
function _fakeconn(_fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD>, _fd2:go.Ref<go._internal.net.Net_t_netfd.T_netFD>, _laddr:go._internal.net.Net_t_sockaddr.T_sockaddr, _raddr:go._internal.net.Net_t_sockaddr.T_sockaddr):{ var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; } {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L142"
            {
                final __type__ = _raddr;
                if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_sockaddrdott_sockaddr.__type__godot_internaldotnetdotNet_t_sockaddrdotT_sockaddr)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }))) {
                    var _r:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : __type__.__underlying__().value);
                    _r = go._internal.net.Net__faketcpaddr._fakeTCPAddr(_r);
                    _raddr = go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }));
                    _laddr = go.Go.asInterface(go._internal.net.Net__faketcpaddr._fakeTCPAddr((go.Go.typeAssert(({
                        final __t__ = _laddr;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_sockaddrdott_sockaddr.__type__godot_internaldotnetdotNet_t_sockaddrdotT_sockaddr)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr })) : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>)), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }));
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_sockaddrdott_sockaddr.__type__godot_internaldotnetdotNet_t_sockaddrdotT_sockaddr)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr }))) {
                    var _r:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : __type__.__underlying__().value);
                    _r = go._internal.net.Net__fakeudpaddr._fakeUDPAddr(_r);
                    _raddr = go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr }));
                    _laddr = go.Go.asInterface(go._internal.net.Net__fakeudpaddr._fakeUDPAddr((go.Go.typeAssert(({
                        final __t__ = _laddr;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_sockaddrdott_sockaddr.__type__godot_internaldotnetdotNet_t_sockaddrdotT_sockaddr)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr })) : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>)), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr }));
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_sockaddrdott_sockaddr.__type__godot_internaldotnetdotNet_t_sockaddrdotT_sockaddr)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr }))) {
                    var _r:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>) : __type__.__underlying__().value);
                    _r = go._internal.net.Net__fakeunixaddr._fakeUnixAddr((@:checkr _fd ?? throw "null pointer dereference")._sotype, _r);
                    _raddr = go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr }));
                    _laddr = go.Go.asInterface((go.Go.setRef(({ net : (@:checkr _r ?? throw "null pointer dereference").net?.__copy__(), name : (@:checkr _r ?? throw "null pointer dereference").name?.__copy__() } : go._internal.net.Net_unixaddr.UnixAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr })) : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr }));
                } else {
                    var _r:go._internal.net.Net_t_sockaddr.T_sockaddr = __type__ == null ? (null : go._internal.net.Net_t_sockaddr.T_sockaddr) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L156"
                    return { _0 : null, _1 : go.Go.asInterface((new go.GoUIntptr(97) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
                };
            };
            (@:checkr _fd ?? throw "null pointer dereference")._laddr = _laddr;
            (@:checkr _fd ?? throw "null pointer dereference")._raddr = _raddr;
            (@:checkr _fd ?? throw "null pointer dereference")._fakeNetFD = (go.Go.setRef(({ _r : go._internal.net.Net__newbufferedpipe._newBufferedPipe((65536 : go.GoInt)), _w : go._internal.net.Net__newbufferedpipe._newBufferedPipe((65536 : go.GoInt)) } : go._internal.net.Net_t_fakenetfd.T_fakeNetFD), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_fakenetfddott_fakenetfd.__type__godot_internaldotnetdotNet_t_fakenetfddotT_fakeNetFD })) : go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>);
            (@:checkr _fd2 ?? throw "null pointer dereference")._fakeNetFD = (go.Go.setRef(({ _r : (@:checkr (@:checkr _fd ?? throw "null pointer dereference")._fakeNetFD ?? throw "null pointer dereference")._w, _w : (@:checkr (@:checkr _fd ?? throw "null pointer dereference")._fakeNetFD ?? throw "null pointer dereference")._r } : go._internal.net.Net_t_fakenetfd.T_fakeNetFD), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_fakenetfddott_fakenetfd.__type__godot_internaldotnetdotNet_t_fakenetfddotT_fakeNetFD })) : go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>);
            (@:checkr _fd2 ?? throw "null pointer dereference")._laddr = (@:checkr _fd ?? throw "null pointer dereference")._raddr;
            (@:checkr _fd2 ?? throw "null pointer dereference")._raddr = (@:checkr _fd ?? throw "null pointer dereference")._laddr;
            var _listener = ({ _network : (@:checkr _fd ?? throw "null pointer dereference")._raddr.network()?.__copy__(), _address : ((@:checkr _fd ?? throw "null pointer dereference")._raddr.string() : go.GoString)?.__copy__() } : go._internal.net.Net_t_fakenetaddr.T_fakeNetAddr);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L177"
            go._internal.net.Net__listenersmu._listenersMu.lock();
            {
                final __f__ = go._internal.net.Net__listenersmu._listenersMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var __tmp__ = (go._internal.net.Net__listeners._listeners != null && go._internal.net.Net__listeners._listeners.__exists__(_listener?.__copy__()) ? { _0 : go._internal.net.Net__listeners._listeners[_listener?.__copy__()], _1 : true } : { _0 : (null : go.Ref<go._internal.net.Net_t_netfd.T_netFD>), _1 : false }), _l:go.Ref<go._internal.net.Net_t_netfd.T_netFD> = __tmp__._0, _ok:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L180"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L181"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; } = { _0 : null, _1 : go.Go.asInterface((new go.GoUIntptr(111) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L183"
            (@:checkr _l ?? throw "null pointer dereference")._fakeNetFD._incoming.__send__(_fd2);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L184"
            {
                final __ret__:{ var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; } = { _0 : _fd, _1 : (null : go.Error) };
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
                return { _0 : (null : go.Ref<go._internal.net.Net_t_netfd.T_netFD>), _1 : (null : go.Error) };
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
                return { _0 : (null : go.Ref<go._internal.net.Net_t_netfd.T_netFD>), _1 : (null : go.Error) };
            };
        };
    }
