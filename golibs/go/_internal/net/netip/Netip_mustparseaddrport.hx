package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function mustParseAddrPort(_s:go.GoString):go._internal.net.netip.Netip_addrport.AddrPort {
        var __tmp__ = go._internal.net.netip.Netip_parseaddrport.parseAddrPort(_s?.__copy__()), _ip:go._internal.net.netip.Netip_addrport.AddrPort = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1100"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1101"
            throw ({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1103"
        return _ip?.__copy__();
    }
