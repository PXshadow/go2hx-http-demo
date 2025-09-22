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
function _filterAddrList(_filter:go._internal.net.Net_ipaddr.IPAddr -> Bool, _ips:go.Slice<go._internal.net.Net_ipaddr.IPAddr>, _inetaddr:go._internal.net.Net_ipaddr.IPAddr -> go._internal.net.Net_addr.Addr, _originalAddr:go.GoString):{ var _0 : go._internal.net.Net_t_addrlist.T_addrList; var _1 : go.Error; } {
        var _addrs:go._internal.net.Net_t_addrlist.T_addrList = (new go._internal.net.Net_t_addrlist.T_addrList(0, 0) : go._internal.net.Net_t_addrlist.T_addrList);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L134"
        if (_ips != null) for (__3 => _ip in _ips) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L135"
            if (((_filter == null) || _filter(_ip?.__copy__()) : Bool)) {
                _addrs = (_addrs.__append__(_inetaddr(_ip?.__copy__())) : go._internal.net.Net_t_addrlist.T_addrList);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L139"
        if ((_addrs.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L140"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ err : go._internal.net.Net__errnosuitableaddress._errNoSuitableAddress.error()?.__copy__(), addr : _originalAddr?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L142"
        return { _0 : _addrs, _1 : (null : go.Error) };
    }
