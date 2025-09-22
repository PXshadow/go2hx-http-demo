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
function _lookupPortMap(_network:go.GoString, _service:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _port = (0 : go.GoInt), _error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L85"
        {
            final __value__ = _network;
            if (__value__ == (("tcp4" : go.GoString)) || __value__ == (("tcp6" : go.GoString))) {
                _network = ("tcp" : go.GoString);
            } else if (__value__ == (("udp4" : go.GoString)) || __value__ == (("udp6" : go.GoString))) {
                _network = ("udp" : go.GoString);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L92"
        {
            var __tmp__ = (go._internal.net.Net__services._services != null && go._internal.net.Net__services._services.__exists__(_network?.__copy__()) ? { _0 : go._internal.net.Net__services._services[_network?.__copy__()], _1 : true } : { _0 : (null : go.GoMap<go.GoString, go.GoInt>), _1 : false }), _m:go.GoMap<go.GoString, go.GoInt> = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                var _lowerService:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(25, 25).__setNumber32__();
                var _n = ((_lowerService.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_service) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L95"
                go._internal.net.Net__lowerasciibytes._lowerASCIIBytes((_lowerService.__slice__(0, _n) : go.Slice<go.GoUInt8>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L96"
                {
                    var __tmp__ = (_m != null && _m.__exists__(((_lowerService.__slice__(0, _n) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__()) ? { _0 : _m[((_lowerService.__slice__(0, _n) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__()], _1 : true } : { _0 : (0 : go.GoInt), _1 : false }), _port:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
                    if ((_ok && (_n == (_service.length)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L97"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _port, _1 : (null : go.Error) };
                            _port = __tmp__._0;
                            _error = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L100"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("unknown port" : go.GoString), addr : ((_network + ("/" : go.GoString)?.__copy__() : go.GoString) + _service?.__copy__() : go.GoString)?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
            _port = __tmp__._0;
            _error = __tmp__._1;
            __tmp__;
        };
    }
