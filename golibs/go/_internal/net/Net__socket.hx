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
function _socket(_ctx:go._internal.context.Context_context.Context, _net:go.GoString, _family:go.GoInt, _sotype:go.GoInt, _proto:go.GoInt, _ipv6only:Bool, _laddr:go._internal.net.Net_t_sockaddr.T_sockaddr, _raddr:go._internal.net.Net_t_sockaddr.T_sockaddr, _ctrlCtxFn:(go._internal.context.Context_context.Context, go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error):{ var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; } {
        var _fd = (go.Go.setRef(({ _family : _family, _sotype : _sotype, _net : _net?.__copy__() } : go._internal.net.Net_t_netfd.T_netFD), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_netfddott_netfd.__type__godot_internaldotnetdotNet_t_netfddotT_netFD })) : go.Ref<go._internal.net.Net_t_netfd.T_netFD>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L51"
        if (((_laddr != null) && (_raddr == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L52"
            return go._internal.net.Net__fakelistener._fakelistener(_fd, _laddr);
        };
        var _fd2 = (go.Go.setRef(({ _family : _family, _sotype : _sotype, _net : _net?.__copy__() } : go._internal.net.Net_t_netfd.T_netFD), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_netfddott_netfd.__type__godot_internaldotnetdotNet_t_netfddotT_netFD })) : go.Ref<go._internal.net.Net_t_netfd.T_netFD>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L55"
        return go._internal.net.Net__fakeconn._fakeconn(_fd, _fd2, _laddr, _raddr);
    }
