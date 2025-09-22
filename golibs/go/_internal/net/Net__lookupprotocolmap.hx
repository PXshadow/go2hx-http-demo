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
function _lookupProtocolMap(_name:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _lowerProtocol:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(25, 25).__setNumber32__();
        var _n = ((_lowerProtocol.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_name) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L69"
        go._internal.net.Net__lowerasciibytes._lowerASCIIBytes((_lowerProtocol.__slice__(0, _n) : go.Slice<go.GoUInt8>));
        var __tmp__ = (go._internal.net.Net__protocols._protocols != null && go._internal.net.Net__protocols._protocols.__exists__(((_lowerProtocol.__slice__(0, _n) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__()) ? { _0 : go._internal.net.Net__protocols._protocols[((_lowerProtocol.__slice__(0, _n) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__()], _1 : true } : { _0 : (0 : go.GoInt), _1 : false }), _proto:go.GoInt = __tmp__._0, _found:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L71"
        if ((!_found || (_n != (_name.length)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L72"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("unknown IP protocol specified" : go.GoString), addr : _name?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L74"
        return { _0 : _proto, _1 : (null : go.Error) };
    }
