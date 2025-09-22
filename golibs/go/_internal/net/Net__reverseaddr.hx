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
function _reverseaddr(_addr:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        var _arpa = ("" : go.GoString), _err = (null : go.Error);
        var _ip = (go._internal.net.Net_parseip.parseIP(_addr?.__copy__()) : go._internal.net.Net_ip.IP);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L31"
        if (_ip == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L32"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("unrecognized address" : go.GoString), name : _addr?.__copy__() } : go._internal.net.Net_dnserror.DNSError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) : go.Ref<go._internal.net.Net_dnserror.DNSError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dnserrordotdnserror.__type__godot_internaldotnetdotNet_dnserrordotDNSError })) };
                _arpa = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L34"
        if (_ip.to4() != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L35"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Error; } = { _0 : (((((((go._internal.internal.itoa.Itoa_uitoa.uitoa((_ip[(15 : go.GoInt)] : go.GoUInt)) + ("." : go.GoString)?.__copy__() : go.GoString) + go._internal.internal.itoa.Itoa_uitoa.uitoa((_ip[(14 : go.GoInt)] : go.GoUInt))?.__copy__() : go.GoString) + ("." : go.GoString)?.__copy__() : go.GoString) + go._internal.internal.itoa.Itoa_uitoa.uitoa((_ip[(13 : go.GoInt)] : go.GoUInt))?.__copy__() : go.GoString) + ("." : go.GoString)?.__copy__() : go.GoString) + go._internal.internal.itoa.Itoa_uitoa.uitoa((_ip[(12 : go.GoInt)] : go.GoUInt))?.__copy__() : go.GoString) + (".in-addr.arpa." : go.GoString)?.__copy__() : go.GoString)?.__copy__(), _1 : (null : go.Error) };
                _arpa = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (((_ip.length) * (4 : go.GoInt) : go.GoInt) + ((("ip6.arpa." : go.GoString) : go.GoString).length) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L40"
        {
            var _i = ((_ip.length) - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                var _v = (_ip[(_i : go.GoInt)] : go.GoUInt8);
_buf = (_buf.__append__(("0123456789abcdef" : go.GoString)[((_v & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)], (46 : go.GoUInt8), ("0123456789abcdef" : go.GoString)[((_v >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)], (46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                _i--;
            };
        };
        _buf = (_buf.__append__(...((("ip6.arpa." : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L49"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Error; } = { _0 : (_buf : go.GoString)?.__copy__(), _1 : (null : go.Error) };
            _arpa = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
