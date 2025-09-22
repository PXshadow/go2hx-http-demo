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
function resolveIPAddr(_network:go.GoString, _address:go.GoString):{ var _0 : go.Ref<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L78"
        if (_network == ((go.Go.str() : go.GoString))) {
            _network = ("ip" : go.GoString);
        };
        var __tmp__ = go._internal.net.Net__parsenetwork._parseNetwork(go._internal.context.Context_background.background(), _network?.__copy__(), false), _afnet:go.GoString = __tmp__._0, __3:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L82"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L83"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L85"
        {
            final __value__ = _afnet;
            if (__value__ == (("ip" : go.GoString)) || __value__ == (("ip4" : go.GoString)) || __value__ == (("ip6" : go.GoString))) {} else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L88"
                return { _0 : null, _1 : go.Go.asInterface((_network : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) };
            };
        };
        var __tmp__ = go._internal.net.Net_defaultresolver.defaultResolver._internetAddrList(go._internal.context.Context_background.background(), _afnet?.__copy__(), _address?.__copy__()), _addrs:go._internal.net.Net_t_addrlist.T_addrList = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L91"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L92"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L94"
        return { _0 : (go.Go.typeAssert(({
            final __t__ = _addrs._forResolve(_network?.__copy__(), _address?.__copy__());
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Ref<go._internal.net.Net_ipaddr.IPAddr>), _1 : (null : go.Error) };
    }
