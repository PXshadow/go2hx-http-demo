package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function _mask6(_n:go.GoInt):go._internal.net.netip.Netip_t_uint128.T_uint128 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/uint128.go#L21"
        return (new go._internal.net.netip.Netip_t_uint128.T_uint128((-1 ^ ((-1i64 : go.GoUInt64) >> _n : go.GoUInt64)), ((-1i64 : go.GoUInt64) << (((128 : go.GoInt) - _n : go.GoInt)) : go.GoUInt64)) : go._internal.net.netip.Netip_t_uint128.T_uint128);
    }
