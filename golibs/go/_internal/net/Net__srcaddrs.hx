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
function _srcAddrs(_addrs:go.Slice<go._internal.net.Net_ipaddr.IPAddr>):go.Slice<go._internal.net.netip.Netip_addr.Addr> {
        var _srcs = (new go.Slice<go._internal.net.netip.Netip_addr.Addr>((_addrs.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_addrs.length : go.GoInt).toBasic() > 0 ? (_addrs.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.net.netip.Netip_addr.Addr)]) : go.Slice<go._internal.net.netip.Netip_addr.Addr>);
        var _dst = ({ port : (9 : go.GoInt) } : go._internal.net.Net_udpaddr.UDPAddr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L46"
        if (_addrs != null) for (_i => _ in _addrs) {
            _dst.iP = _addrs[(_i : go.GoInt)].iP;
            _dst.zone = _addrs[(_i : go.GoInt)].zone?.__copy__();
            var __tmp__ = go._internal.net.Net_dialudp.dialUDP(("udp" : go.GoString), null, (go.Go.setRef(_dst, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr })) : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>)), _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L50"
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L51"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = _c.localAddr();
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr })) : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>), _1 : false };
                    }, _src = __tmp__._0, _ok = __tmp__._1;
                    if (_ok) {
                        {
                            var __tmp__ = go._internal.net.netip.Netip_addrfromslice.addrFromSlice((@:checkr _src ?? throw "null pointer dereference").iP);
                            _srcs[(_i : go.GoInt)] = @:tmpset0 __tmp__._0?.__copy__();
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L54"
                _c.close();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/addrselect.go#L57"
        return _srcs;
    }
