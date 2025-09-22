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
function resolveTCPAddr(_network:go.GoString, _address:go.GoString):{ var _0 : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L85"
        {
            final __value__ = _network;
            if (__value__ == (("tcp" : go.GoString)) || __value__ == (("tcp4" : go.GoString)) || __value__ == (("tcp6" : go.GoString))) {} else if (__value__ == ((go.Go.str() : go.GoString))) {
                _network = ("tcp" : go.GoString);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L90"
                return { _0 : null, _1 : go.Go.asInterface((_network : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) };
            };
        };
        var __tmp__ = go._internal.net.Net_defaultresolver.defaultResolver._internetAddrList(go._internal.context.Context_background.background(), _network?.__copy__(), _address?.__copy__()), _addrs:go._internal.net.Net_t_addrlist.T_addrList = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L93"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L94"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L96"
        return { _0 : (go.Go.typeAssert(({
            final __t__ = _addrs._forResolve(_network?.__copy__(), _address?.__copy__());
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr })) : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>), _1 : (null : go.Error) };
    }
