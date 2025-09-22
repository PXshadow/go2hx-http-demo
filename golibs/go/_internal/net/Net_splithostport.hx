package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
function splitHostPort(_hostport:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } {
        var _host = ("" : go.GoString), _port = ("" : go.GoString), _err = (null : go.Error);
        {};
        var _addrErr = (function(_addr:go.GoString, _why:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } {
            var _host = ("" : go.GoString), _port = ("" : go.GoString), _err = (null : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L170"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : go.Go.asInterface((go.Go.setRef(({ err : _why?.__copy__(), addr : _addr?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
                _host = __tmp__._0;
                _port = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        } : (go.GoString, go.GoString) -> { var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; });
        var __tv0 = (0 : go.GoInt), __tv1 = (0 : go.GoInt);
var _k = __tv1, _j = __tv0;
        var _i = (go._internal.net.Net__last._last(_hostport?.__copy__(), (58 : go.GoUInt8)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L176"
        if ((_i < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L177"
            return _addrErr(_hostport?.__copy__(), ("missing port in address" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L180"
        if (_hostport[(0 : go.GoInt)] == ((91 : go.GoUInt8))) {
            var _end = (go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_hostport?.__copy__(), (93 : go.GoUInt8)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L183"
            if ((_end < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L184"
                return _addrErr(_hostport?.__copy__(), ("missing \']\' in address" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L186"
            {
                final __value__ = (_end + (1 : go.GoInt) : go.GoInt);
                if (__value__ == ((_hostport.length))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L189"
                    return _addrErr(_hostport?.__copy__(), ("missing port in address" : go.GoString));
                } else if (__value__ == (_i)) {} else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L195"
                    if (_hostport[(_end + (1 : go.GoInt) : go.GoInt)] == ((58 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L196"
                        return _addrErr(_hostport?.__copy__(), ("too many colons in address" : go.GoString));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L198"
                    return _addrErr(_hostport?.__copy__(), ("missing port in address" : go.GoString));
                };
            };
            _host = (_hostport.__slice__((1 : go.GoInt), _end) : go.GoString)?.__copy__();
            {
                final __tmp__0 = (1 : go.GoInt);
                final __tmp__1 = (_end + (1 : go.GoInt) : go.GoInt);
                _j = @:binopAssign __tmp__0;
                _k = @:binopAssign __tmp__1;
            };
        } else {
            _host = (_hostport.__slice__(0, _i) : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L204"
            if ((go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_host?.__copy__(), (58 : go.GoUInt8)) >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L205"
                return _addrErr(_hostport?.__copy__(), ("too many colons in address" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L208"
        if ((go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString((_hostport.__slice__(_j) : go.GoString)?.__copy__(), (91 : go.GoUInt8)) >= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L209"
            return _addrErr(_hostport?.__copy__(), ("unexpected \'[\' in address" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L211"
        if ((go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString((_hostport.__slice__(_k) : go.GoString)?.__copy__(), (93 : go.GoUInt8)) >= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L212"
            return _addrErr(_hostport?.__copy__(), ("unexpected \']\' in address" : go.GoString));
        };
        _port = (_hostport.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ipsock.go#L216"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : _host?.__copy__(), _1 : _port?.__copy__(), _2 : (null : go.Error) };
            _host = __tmp__._0;
            _port = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
