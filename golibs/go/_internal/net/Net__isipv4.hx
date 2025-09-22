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
function _isIPv4(_addr:go._internal.net.Net_addr.Addr):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L64"
        {
            final __type__ = _addr;
            if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr }))) {
                var _addr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L66"
                return (@:checkr _addr ?? throw "null pointer dereference").iP.to4() != null;
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr }))) {
                var _addr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L68"
                return (@:checkr _addr ?? throw "null pointer dereference").iP.to4() != null;
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }))) {
                var _addr:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = __type__ == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L70"
                return (@:checkr _addr ?? throw "null pointer dereference").iP.to4() != null;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L72"
        return false;
    }
