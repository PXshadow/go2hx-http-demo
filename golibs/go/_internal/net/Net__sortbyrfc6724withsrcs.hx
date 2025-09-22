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
function _sortByRFC6724withSrcs(_addrs:go.Slice<go._internal.net.Net_ipaddr.IPAddr>, _srcs:go.Slice<go._internal.net.netip.Netip_addr.Addr>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L22"
        if ((_addrs.length) != ((_srcs.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L23"
            throw new go.AnyInterface(("internal error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _addrAttr = (new go.Slice<go._internal.net.Net_t_ipattr.T_ipAttr>((_addrs.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_addrs.length : go.GoInt).toBasic() > 0 ? (_addrs.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.net.Net_t_ipattr.T_ipAttr)]) : go.Slice<go._internal.net.Net_t_ipattr.T_ipAttr>);
        var _srcAttr = (new go.Slice<go._internal.net.Net_t_ipattr.T_ipAttr>((_srcs.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_srcs.length : go.GoInt).toBasic() > 0 ? (_srcs.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.net.Net_t_ipattr.T_ipAttr)]) : go.Slice<go._internal.net.Net_t_ipattr.T_ipAttr>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L27"
        if (_addrs != null) for (_i => _v in _addrs) {
            var __tmp__ = go._internal.net.netip.Netip_addrfromslice.addrFromSlice(_v.iP), _addrAttrIP:go._internal.net.netip.Netip_addr.Addr = __tmp__._0, __3:Bool = __tmp__._1;
            _addrAttr[(_i : go.GoInt)] = go._internal.net.Net__ipattrof._ipAttrOf(_addrAttrIP?.__copy__())?.__copy__();
            _srcAttr[(_i : go.GoInt)] = go._internal.net.Net__ipattrof._ipAttrOf(_srcs[(_i : go.GoInt)])?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L32"
        go._internal.sort.Sort_stable.stable(go.Go.asInterface((go.Go.setRef(({ _addrs : _addrs, _addrAttr : _addrAttr, _srcs : _srcs, _srcAttr : _srcAttr } : go._internal.net.Net_t_byrfc6724.T_byRFC6724), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_byrfc6724dott_byrfc6724.__type__godot_internaldotnetdotNet_t_byrfc6724dotT_byRFC6724 })) : go.Ref<go._internal.net.Net_t_byrfc6724.T_byRFC6724>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_byrfc6724dott_byrfc6724.__type__godot_internaldotnetdotNet_t_byrfc6724dotT_byRFC6724 })));
    }
