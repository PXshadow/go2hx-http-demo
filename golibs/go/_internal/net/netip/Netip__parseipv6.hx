package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function _parseIPv6(_in:go.GoString):{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : go.Error; } {
        var _s = (_in?.__copy__() : go.GoString);
        var _zone = ((go.Go.str() : go.GoString)?.__copy__() : go.GoString);
        var _i = (go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_s?.__copy__(), (37 : go.GoUInt8)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L205"
        if (_i != ((-1 : go.GoInt))) {
            {
                final __tmp__0 = (_s.__slice__(0, _i) : go.GoString)?.__copy__();
                final __tmp__1 = (_s.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
                _s = @:binopAssign __tmp__0;
                _zone = @:binopAssign __tmp__1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L207"
            if (_zone == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L209"
                return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in?.__copy__(), _msg : ("zone must be a non-empty string" : go.GoString) } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
            };
        };
        var _ip:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        var _ellipsis = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L217"
        if (((((_s.length) >= (2 : go.GoInt) : Bool) && _s[(0 : go.GoInt)] == ((58 : go.GoUInt8)) : Bool) && (_s[(1 : go.GoInt)] == (58 : go.GoUInt8)) : Bool)) {
            _ellipsis = (0 : go.GoInt);
            _s = (_s.__slice__((2 : go.GoInt)) : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L221"
            if ((_s.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L222"
                return { _0 : go._internal.net.netip.Netip_ipv6unspecified.iPv6Unspecified().withZone(_zone?.__copy__())?.__copy__(), _1 : (null : go.Error) };
            };
        };
        _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L228"
        while ((_i < (16 : go.GoInt) : Bool)) {
            var _off = (0 : go.GoInt);
            var _acc = ((0u32 : go.GoUInt32) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L233"
            while ((_off < (_s.length) : Bool)) {
                var _c = (_s[(_off : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L235"
                if (((_c >= (48 : go.GoUInt8) : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool)) {
                    _acc = (((_acc << (4i64 : go.GoUInt64) : go.GoUInt32)) + ((_c - (48 : go.GoUInt8) : go.GoUInt8) : go.GoUInt32) : go.GoUInt32);
                } else if (((_c >= (97 : go.GoUInt8) : Bool) && (_c <= (102 : go.GoUInt8) : Bool) : Bool)) {
                    _acc = (((_acc << (4i64 : go.GoUInt64) : go.GoUInt32)) + (((_c - (97 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8) : go.GoUInt32) : go.GoUInt32);
                } else if (((_c >= (65 : go.GoUInt8) : Bool) && (_c <= (70 : go.GoUInt8) : Bool) : Bool)) {
                    _acc = (((_acc << (4i64 : go.GoUInt64) : go.GoUInt32)) + (((_c - (65 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8) : go.GoUInt32) : go.GoUInt32);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L242"
                    break;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L244"
                if ((_acc > (65535u32 : go.GoUInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L246"
                    return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in.__copy__(), _msg : ("IPv6 field has value >=2^16" : go.GoString), _at : _s.__copy__() } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                };
                _off++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L249"
            if (_off == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L251"
                return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in?.__copy__(), _msg : ("each colon-separated field must have at least one digit" : go.GoString), _at : _s?.__copy__() } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L255"
            if (((_off < (_s.length) : Bool) && (_s[(_off : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L256"
                if (((_ellipsis < (0 : go.GoInt) : Bool) && (_i != (12 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L258"
                    return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in?.__copy__(), _msg : ("embedded IPv4 address must replace the final 2 fields of the address" : go.GoString), _at : _s?.__copy__() } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L260"
                if (((_i + (4 : go.GoInt) : go.GoInt) > (16 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L262"
                    return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in?.__copy__(), _msg : ("too many hex fields to fit an embedded IPv4 at the end of the address" : go.GoString), _at : _s?.__copy__() } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                };
                var __tmp__ = go._internal.net.netip.Netip__parseipv4._parseIPv4(_s?.__copy__()), _ip4:go._internal.net.netip.Netip_addr.Addr = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L268"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L269"
                    return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in?.__copy__(), _msg : _err.error()?.__copy__(), _at : _s?.__copy__() } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                };
                _ip[(_i : go.GoInt)] = _ip4._v4((0 : go.GoUInt8));
                _ip[(_i + (1 : go.GoInt) : go.GoInt)] = _ip4._v4((1 : go.GoUInt8));
                _ip[(_i + (2 : go.GoInt) : go.GoInt)] = _ip4._v4((2 : go.GoUInt8));
                _ip[(_i + (3 : go.GoInt) : go.GoInt)] = _ip4._v4((3 : go.GoUInt8));
                _s = (go.Go.str() : go.GoString)?.__copy__();
                _i = (_i + ((4 : go.GoInt)) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L277"
                break;
            };
            _ip[(_i : go.GoInt)] = ((_acc >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8);
            _ip[(_i + (1 : go.GoInt) : go.GoInt)] = (_acc : go.GoUInt8);
            _i = (_i + ((2 : go.GoInt)) : go.GoInt);
            _s = (_s.__slice__(_off) : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L287"
            if ((_s.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L288"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L292"
            if (_s[(0 : go.GoInt)] != ((58 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L293"
                return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in?.__copy__(), _msg : ("unexpected character, want colon" : go.GoString), _at : _s?.__copy__() } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
            } else if ((_s.length) == ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L295"
                return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in?.__copy__(), _msg : ("colon must be followed by more characters" : go.GoString), _at : _s?.__copy__() } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
            };
            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L300"
            if (_s[(0 : go.GoInt)] == ((58 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L301"
                if ((_ellipsis >= (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L302"
                    return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in?.__copy__(), _msg : ("multiple :: in address" : go.GoString), _at : _s?.__copy__() } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                };
                _ellipsis = _i;
                _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L306"
                if ((_s.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L307"
                    break;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L313"
        if ((_s.length) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L314"
            return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in?.__copy__(), _msg : ("trailing garbage after address" : go.GoString), _at : _s?.__copy__() } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L318"
        if ((_i < (16 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L319"
            if ((_ellipsis < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L320"
                return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in?.__copy__(), _msg : ("address string too short" : go.GoString) } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
            };
            var _n = ((16 : go.GoInt) - _i : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L323"
            {
                var _j = (_i - (1 : go.GoInt) : go.GoInt);
                while ((_j >= _ellipsis : Bool)) {
                    _ip[(_j + _n : go.GoInt)] = _ip[(_j : go.GoInt)];
                    _j--;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L326"
            {
                var _j = ((_ellipsis + _n : go.GoInt) - (1 : go.GoInt) : go.GoInt);
                while ((_j >= _ellipsis : Bool)) {
                    _ip[(_j : go.GoInt)] = (0 : go.GoUInt8);
                    _j--;
                };
            };
        } else if ((_ellipsis >= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L331"
            return { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _in?.__copy__(), _msg : ("the :: must expand to at least one field of zeros" : go.GoString) } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L333"
        return { _0 : go._internal.net.netip.Netip_addrfrom16.addrFrom16(_ip?.__copy__()).withZone(_zone?.__copy__())?.__copy__(), _1 : (null : go.Error) };
    }
