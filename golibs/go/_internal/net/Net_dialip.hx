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
function dialIP(_network:go.GoString, _laddr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>, _raddr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):{ var _0 : go.Ref<go._internal.net.Net_ipconn.IPConn>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L212"
        if (({
            final value = _raddr;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L213"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : ("dial" : go.GoString), net : _network?.__copy__(), source : _laddr._opAddr(), addr : (null : go._internal.net.Net_addr.Addr), err : go._internal.net.Net__errmissingaddress._errMissingAddress } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var _sd = (go.Go.setRef(({ _network : _network?.__copy__(), _address : (_raddr.string() : go.GoString)?.__copy__() } : go._internal.net.Net_t_sysdialer.T_sysDialer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_sysdialerdott_sysdialer.__type__godot_internaldotnetdotNet_t_sysdialerdotT_sysDialer })) : go.Ref<go._internal.net.Net_t_sysdialer.T_sysDialer>);
        var __tmp__ = _sd._dialIP(go._internal.context.Context_background.background(), _laddr, _raddr), _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L217"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L218"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : ("dial" : go.GoString), net : _network?.__copy__(), source : _laddr._opAddr(), addr : _raddr._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L220"
        return { _0 : _c, _1 : (null : go.Error) };
    }
