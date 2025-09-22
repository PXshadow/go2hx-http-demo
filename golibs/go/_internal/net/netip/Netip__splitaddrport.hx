package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function _splitAddrPort(_s:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; var _3 : go.Error; } {
        var _ip = ("" : go.GoString), _port = ("" : go.GoString), _v6 = false, _err = (null : go.Error);
        var _i = (go._internal.net.netip.Netip__stringslastindexbyte._stringsLastIndexByte(_s?.__copy__(), (58 : go.GoUInt8)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1047"
        if (_i == ((-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1048"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; var _3 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false, _3 : go._internal.errors.Errors_new_.new_(("not an ip:port" : go.GoString)) };
                _ip = __tmp__._0;
                _port = __tmp__._1;
                _v6 = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        {
            final __tmp__0 = (_s.__slice__(0, _i) : go.GoString)?.__copy__();
            final __tmp__1 = (_s.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
            _ip = @:binopAssign __tmp__0;
            _port = @:binopAssign __tmp__1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1052"
        if ((_ip.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1053"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; var _3 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false, _3 : go._internal.errors.Errors_new_.new_(("no IP" : go.GoString)) };
                _ip = __tmp__._0;
                _port = __tmp__._1;
                _v6 = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1055"
        if ((_port.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1056"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; var _3 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false, _3 : go._internal.errors.Errors_new_.new_(("no port" : go.GoString)) };
                _ip = __tmp__._0;
                _port = __tmp__._1;
                _v6 = __tmp__._2;
                _err = __tmp__._3;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1058"
        if (_ip[(0 : go.GoInt)] == ((91 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1059"
            if ((((_ip.length) < (2 : go.GoInt) : Bool) || (_ip[((_ip.length) - (1 : go.GoInt) : go.GoInt)] != (93 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1060"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; var _3 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false, _3 : go._internal.errors.Errors_new_.new_(("missing ]" : go.GoString)) };
                    _ip = __tmp__._0;
                    _port = __tmp__._1;
                    _v6 = __tmp__._2;
                    _err = __tmp__._3;
                    __tmp__;
                };
            };
            _ip = (_ip.__slice__((1 : go.GoInt), ((_ip.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
            _v6 = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L1066"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; var _3 : go.Error; } = { _0 : _ip?.__copy__(), _1 : _port?.__copy__(), _2 : _v6, _3 : (null : go.Error) };
            _ip = __tmp__._0;
            _port = __tmp__._1;
            _v6 = __tmp__._2;
            _err = __tmp__._3;
            __tmp__;
        };
    }
