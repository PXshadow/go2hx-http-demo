package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function addrFrom16(_addr:go.GoArray<go.GoUInt8>):go._internal.net.netip.Netip_addr.Addr {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L102"
        return ({ _addr : (new go._internal.net.netip.Netip_t_uint128.T_uint128(go._internal.net.netip.Netip__beuint64._beUint64((_addr.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.net.netip.Netip__beuint64._beUint64((_addr.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>))) : go._internal.net.netip.Netip_t_uint128.T_uint128), _z : go._internal.net.netip.Netip__z6noz._z6noz } : go._internal.net.netip.Netip_addr.Addr);
    }
