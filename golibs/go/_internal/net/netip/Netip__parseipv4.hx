package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function _parseIPv4(_s:go.GoString):{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : go.Error; } {
        var _ip = ({} : go._internal.net.netip.Netip_addr.Addr), _err = (null : go.Error);
        var _fields:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
        var _val:go.GoInt = (0 : go.GoInt), _pos:go.GoInt = (0 : go.GoInt);
        var _digLen:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L159"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L160"
                if (((_s[(_i : go.GoInt)] >= (48 : go.GoUInt8) : Bool) && (_s[(_i : go.GoInt)] <= (57 : go.GoUInt8) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L161"
                    if (((_digLen == (1 : go.GoInt)) && (_val == (0 : go.GoInt)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L162"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : go.Error; } = { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _s.__copy__(), _msg : ("IPv4 field has octet with leading zero" : go.GoString) } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                            _ip = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                    _val = (((_val * (10 : go.GoInt) : go.GoInt) + (_s[(_i : go.GoInt)] : go.GoInt) : go.GoInt) - (48 : go.GoInt) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L165"
                    _digLen++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L166"
                    if ((_val > (255 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L167"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : go.Error; } = { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _s.__copy__(), _msg : ("IPv4 field has value >255" : go.GoString) } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                            _ip = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                } else if (_s[(_i : go.GoInt)] == ((46 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L173"
                    if (((_i == ((0 : go.GoInt)) || _i == (((_s.length) - (1 : go.GoInt) : go.GoInt)) : Bool) || (_s[(_i - (1 : go.GoInt) : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L174"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : go.Error; } = { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _s.__copy__(), _msg : ("IPv4 field must have at least one digit" : go.GoString), _at : (_s.__slice__(_i) : go.GoString).__copy__() } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                            _ip = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L177"
                    if (_pos == ((3 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L178"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : go.Error; } = { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _s.__copy__(), _msg : ("IPv4 address too long" : go.GoString) } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                            _ip = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                    _fields[(_pos : go.GoInt)] = (_val : go.GoUInt8);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L181"
                    _pos++;
                    _val = (0 : go.GoInt);
                    _digLen = (0 : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L185"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : go.Error; } = { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _s.__copy__(), _msg : ("unexpected character" : go.GoString), _at : (_s.__slice__(_i) : go.GoString).__copy__() } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                        _ip = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L188"
        if ((_pos < (3 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L189"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : go.Error; } = { _0 : (new go._internal.net.netip.Netip_addr.Addr() : go._internal.net.netip.Netip_addr.Addr), _1 : go.Go.asInterface(({ _in : _s?.__copy__(), _msg : ("IPv4 address too short" : go.GoString) } : go._internal.net.netip.Netip_t_parseaddrerror.T_parseAddrError), _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_parseaddrerrordott_parseaddrerror.__type__godot_internaldotnetdotnetipdotNetip_t_parseaddrerrordotT_parseAddrError) };
                _ip = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        _fields[(3 : go.GoInt)] = (_val : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L192"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.netip.Netip_addr.Addr; var _1 : go.Error; } = { _0 : go._internal.net.netip.Netip_addrfrom4.addrFrom4(_fields?.__copy__())?.__copy__(), _1 : (null : go.Error) };
            _ip = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
