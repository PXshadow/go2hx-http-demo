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
function parseCIDR(_s:go.GoString):{ var _0 : go._internal.net.Net_ip.IP; var _1 : go.Ref<go._internal.net.Net_ipnet.IPNet>; var _2 : go.Error; } {
        var _i = (go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_s?.__copy__(), (47 : go.GoUInt8)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L519"
        if ((_i < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L520"
            return { _0 : null, _1 : null, _2 : go.Go.asInterface((go.Go.setRef(({ type : ("CIDR address" : go.GoString), text : _s?.__copy__() } : go._internal.net.Net_parseerror.ParseError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_parseerrordotparseerror.__type__godot_internaldotnetdotNet_parseerrordotParseError })) : go.Ref<go._internal.net.Net_parseerror.ParseError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_parseerrordotparseerror.__type__godot_internaldotnetdotNet_parseerrordotParseError })) };
        };
        var __tv0 = ((_s.__slice__(0, _i) : go.GoString)?.__copy__() : go.GoString), __tv1 = ((_s.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__() : go.GoString);
var _mask = __tv1, _addr = __tv0;
        var __tmp__ = go._internal.net.netip.Netip_parseaddr.parseAddr(_addr?.__copy__()), _ipAddr:go._internal.net.netip.Netip_addr.Addr = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L525"
        if (((_err != null) || (_ipAddr.zone() != (go.Go.str() : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L526"
            return { _0 : null, _1 : null, _2 : go.Go.asInterface((go.Go.setRef(({ type : ("CIDR address" : go.GoString), text : _s?.__copy__() } : go._internal.net.Net_parseerror.ParseError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_parseerrordotparseerror.__type__godot_internaldotnetdotNet_parseerrordotParseError })) : go.Ref<go._internal.net.Net_parseerror.ParseError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_parseerrordotparseerror.__type__godot_internaldotnetdotNet_parseerrordotParseError })) };
        };
        var __tmp__ = go._internal.net.Net__dtoi._dtoi(_mask?.__copy__()), _n:go.GoInt = __tmp__._0, _i:go.GoInt = __tmp__._1, _ok:Bool = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L530"
        if ((((!_ok || _i != ((_mask.length)) : Bool) || (_n < (0 : go.GoInt) : Bool) : Bool) || (_n > _ipAddr.bitLen() : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L531"
            return { _0 : null, _1 : null, _2 : go.Go.asInterface((go.Go.setRef(({ type : ("CIDR address" : go.GoString), text : _s?.__copy__() } : go._internal.net.Net_parseerror.ParseError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_parseerrordotparseerror.__type__godot_internaldotnetdotNet_parseerrordotParseError })) : go.Ref<go._internal.net.Net_parseerror.ParseError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_parseerrordotparseerror.__type__godot_internaldotnetdotNet_parseerrordotParseError })) };
        };
        var _m = (go._internal.net.Net_cidrmask.cIDRMask(_n, _ipAddr.bitLen()) : go._internal.net.Net_ipmask.IPMask);
        var _addr16 = _ipAddr.as16()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L535"
        return { _0 : ((_addr16.__slice__(0) : go.Slice<go.GoUInt8>) : go._internal.net.Net_ip.IP), _1 : (go.Go.setRef(({ iP : ((_addr16.__slice__(0) : go.Slice<go.GoUInt8>) : go._internal.net.Net_ip.IP).mask(_m), mask : _m } : go._internal.net.Net_ipnet.IPNet), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipnetdotipnet.__type__godot_internaldotnetdotNet_ipnetdotIPNet })) : go.Ref<go._internal.net.Net_ipnet.IPNet>), _2 : (null : go.Error) };
    }
