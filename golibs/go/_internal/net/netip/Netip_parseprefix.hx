package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function parsePrefix(_s:go.GoString):{ var _0 : go._internal.net.netip.Netip_prefix.Prefix; var _1 : go.Error; } {
        var _i = (go._internal.net.netip.Netip__stringslastindexbyte._stringsLastIndexByte(_s?.__copy__(), (47 : go.GoUInt8)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1278"
        if ((_i < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1279"
            return { _0 : (new go._internal.net.netip.Netip_prefix.Prefix() : go._internal.net.netip.Netip_prefix.Prefix), _1 : go._internal.errors.Errors_new_.new_(((("netip.ParsePrefix(" : go.GoString) + go._internal.strconv.Strconv_quote.quote(_s?.__copy__())?.__copy__() : go.GoString) + ("): no \'/\'" : go.GoString)?.__copy__() : go.GoString)?.__copy__()) };
        };
        var __tmp__ = go._internal.net.netip.Netip_parseaddr.parseAddr((_s.__slice__(0, _i) : go.GoString)?.__copy__()), _ip:go._internal.net.netip.Netip_addr.Addr = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1282"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1283"
            return { _0 : (new go._internal.net.netip.Netip_prefix.Prefix() : go._internal.net.netip.Netip_prefix.Prefix), _1 : go._internal.errors.Errors_new_.new_((((("netip.ParsePrefix(" : go.GoString) + go._internal.strconv.Strconv_quote.quote(_s?.__copy__())?.__copy__() : go.GoString) + ("): " : go.GoString)?.__copy__() : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1286"
        if ((_ip.is6() && (_ip._z != go._internal.net.netip.Netip__z6noz._z6noz) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1287"
            return { _0 : (new go._internal.net.netip.Netip_prefix.Prefix() : go._internal.net.netip.Netip_prefix.Prefix), _1 : go._internal.errors.Errors_new_.new_(((("netip.ParsePrefix(" : go.GoString) + go._internal.strconv.Strconv_quote.quote(_s?.__copy__())?.__copy__() : go.GoString) + ("): IPv6 zones cannot be present in a prefix" : go.GoString)?.__copy__() : go.GoString)?.__copy__()) };
        };
        var _bitsStr = ((_s.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__() : go.GoString);
        var __tmp__ = go._internal.strconv.Strconv_atoi.atoi(_bitsStr?.__copy__()), _bits:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1292"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1293"
            return { _0 : (new go._internal.net.netip.Netip_prefix.Prefix() : go._internal.net.netip.Netip_prefix.Prefix), _1 : go._internal.errors.Errors_new_.new_((((("netip.ParsePrefix(" : go.GoString) + go._internal.strconv.Strconv_quote.quote(_s?.__copy__())?.__copy__() : go.GoString) + ("): bad bits after slash: " : go.GoString)?.__copy__() : go.GoString) + go._internal.strconv.Strconv_quote.quote(_bitsStr?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
        };
        var _maxBits = (32 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1296"
        if (_ip.is6()) {
            _maxBits = (128 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1299"
        if (((_bits < (0 : go.GoInt) : Bool) || (_bits > _maxBits : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1300"
            return { _0 : (new go._internal.net.netip.Netip_prefix.Prefix() : go._internal.net.netip.Netip_prefix.Prefix), _1 : go._internal.errors.Errors_new_.new_(((("netip.ParsePrefix(" : go.GoString) + go._internal.strconv.Strconv_quote.quote(_s?.__copy__())?.__copy__() : go.GoString) + ("): prefix length out of range" : go.GoString)?.__copy__() : go.GoString)?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1302"
        return { _0 : go._internal.net.netip.Netip_prefixfrom.prefixFrom(_ip?.__copy__(), _bits)?.__copy__(), _1 : (null : go.Error) };
    }
