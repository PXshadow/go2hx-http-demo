package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function addrPortFrom(_ip:go._internal.net.netip.Netip_addr.Addr, _port:go.GoUInt16):go._internal.net.netip.Netip_addrport.AddrPort {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1032"
        return ({ _ip : _ip?.__copy__(), _port : _port } : go._internal.net.netip.Netip_addrport.AddrPort);
    }
