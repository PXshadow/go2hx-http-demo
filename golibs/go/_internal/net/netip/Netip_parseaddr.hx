package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function parseAddr(_s:go.GoString):{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L115"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L116"
                {
                    final __value__ = _s[(_i : go.GoInt)];
                    if (__value__ == ((46 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L118"
                        return go._internal.net.netip.Netip__parseipv4._parseIPv4(_s.__copy__());
                    } else if (__value__ == ((58 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L120"
                        return go._internal.net.netip.Netip__parseipv6._parseIPv6(_s.__copy__());
                    } else if (__value__ == ((37 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L124"
                        return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _s.__copy__(), _msg : ("missing IPv6 address" : go.GoString) } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L127"
        return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _s?.__copy__(), _msg : ("unable to parse IP" : go.GoString) } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
    }
