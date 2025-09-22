package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function prefixFrom(_ip:go._internal.net.netip.Netip_addr.Addr, _bits:go.GoInt):go._internal.net.netip.Netip_prefix.Prefix {
        var _bitsPlusOne:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1242"
        if (((!_ip._isZero() && (_bits >= (0 : go.GoInt) : Bool) : Bool) && (_bits <= _ip.bitLen() : Bool) : Bool)) {
            _bitsPlusOne = ((_bits : go.GoUInt8) + (1 : go.GoUInt8) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1245"
        return ({ _ip : _ip._withoutZone()?.__copy__(), _bitsPlusOne : _bitsPlusOne } : go._internal.net.netip.Netip_prefix.Prefix);
    }
