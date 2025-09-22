package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function iPv6Loopback():go._internal.net.netip.Netip_addr.Addr {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L82"
        return go._internal.net.netip.Netip_addrfrom16.addrFrom16({
            var s:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16, ...[for (i in 0 ... 16) 0]);
            s[15] = (1 : go.GoUInt8);
            s;
        })?.__copy__();
    }
