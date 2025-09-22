package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function addrFrom4(_addr:go.GoArray<go.GoUInt8>):go._internal.net.netip.Netip_addr.Addr {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L92"
        return ({ _addr : (new go._internal.net.netip.Netip_t_uint128.T_uint128((0i64 : go.GoUInt64), (((((281470681743360i64 : go.GoUInt64) | ((_addr[(0 : go.GoInt)] : go.GoUInt64) << (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_addr[(1 : go.GoInt)] : go.GoUInt64) << (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_addr[(2 : go.GoInt)] : go.GoUInt64) << (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | (_addr[(3 : go.GoInt)] : go.GoUInt64) : go.GoUInt64)) : go._internal.net.netip.Netip_t_uint128.T_uint128), _z : go._internal.net.netip.Netip__z4._z4 } : go._internal.net.netip.Netip_addr.Addr);
    }
