package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function iPv4Unspecified():go._internal.net.netip.Netip_addr.Addr {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L88"
        return go._internal.net.netip.Netip_addrfrom4.addrFrom4((new go.GoArray<go.GoUInt8>(4, 4, ...[]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__();
    }
