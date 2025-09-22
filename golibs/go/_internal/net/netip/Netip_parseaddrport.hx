package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function parseAddrPort(_s:go.GoString):{ var _0 : go._internal.net.netip.Netip_addrport.AddrPort; var _1 : go.Error; } {
        var _ipp:go._internal.net.netip.Netip_addrport.AddrPort = ({} : go._internal.net.netip.Netip_addrport.AddrPort);
        var __tmp__ = go._internal.net.netip.Netip__splitaddrport._splitAddrPort(_s?.__copy__()), _ip:go.GoString = __tmp__._0, _port:go.GoString = __tmp__._1, _v6:Bool = __tmp__._2, _err:go.Error = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1076"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1077"
            return { _0 : _ipp?.__copy__(), _1 : _err };
        };
        var __tmp__ = go._internal.strconv.Strconv_parseuint.parseUint(_port?.__copy__(), (10 : go.GoInt), (16 : go.GoInt)), _port16:go.GoUInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1080"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1081"
            return { _0 : _ipp?.__copy__(), _1 : go._internal.errors.Errors_new_.new_((((("invalid port " : go.GoString) + go._internal.strconv.Strconv_quote.quote(_port?.__copy__())?.__copy__() : go.GoString) + (" parsing " : go.GoString)?.__copy__() : go.GoString) + go._internal.strconv.Strconv_quote.quote(_s?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
        };
        _ipp._port = (_port16 : go.GoUInt16);
        {
            var __tmp__ = go._internal.net.netip.Netip_parseaddr.parseAddr(_ip?.__copy__());
            _ipp._ip = @:tmpset0 __tmp__._0?.__copy__();
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1085"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1086"
            return { _0 : (new go._internal.net.netip.Netip_addrport.AddrPort() : go._internal.net.netip.Netip_addrport.AddrPort), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1088"
        if ((_v6 && _ipp._ip.is4() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1089"
            return { _0 : (new go._internal.net.netip.Netip_addrport.AddrPort() : go._internal.net.netip.Netip_addrport.AddrPort), _1 : go._internal.errors.Errors_new_.new_(((("invalid ip:port " : go.GoString) + go._internal.strconv.Strconv_quote.quote(_s?.__copy__())?.__copy__() : go.GoString) + (", square brackets can only be used with IPv6 addresses" : go.GoString)?.__copy__() : go.GoString)?.__copy__()) };
        } else if ((!_v6 && _ipp._ip.is6() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1091"
            return { _0 : (new go._internal.net.netip.Netip_addrport.AddrPort() : go._internal.net.netip.Netip_addrport.AddrPort), _1 : go._internal.errors.Errors_new_.new_(((("invalid ip:port " : go.GoString) + go._internal.strconv.Strconv_quote.quote(_s?.__copy__())?.__copy__() : go.GoString) + (", IPv6 addresses must be surrounded by square brackets" : go.GoString)?.__copy__() : go.GoString)?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1093"
        return { _0 : _ipp?.__copy__(), _1 : (null : go.Error) };
    }
