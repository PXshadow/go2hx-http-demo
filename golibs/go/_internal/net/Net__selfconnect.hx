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
function _selfConnect(_fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD>, _err:go.Error):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L119"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L120"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L131"
        if ((((@:checkr _fd ?? throw "null pointer dereference")._laddr == null) || ((@:checkr _fd ?? throw "null pointer dereference")._raddr == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L132"
            return true;
        };
        var _l = (go.Go.typeAssert(({
            final __t__ = (@:checkr _fd ?? throw "null pointer dereference")._laddr;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr })) : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>);
        var _r = (go.Go.typeAssert(({
            final __t__ = (@:checkr _fd ?? throw "null pointer dereference")._raddr;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr })) : go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L136"
        return (((@:checkr _l ?? throw "null pointer dereference").port == (@:checkr _r ?? throw "null pointer dereference").port) && (@:checkr _l ?? throw "null pointer dereference").iP.equal((@:checkr _r ?? throw "null pointer dereference").iP) : Bool);
    }
