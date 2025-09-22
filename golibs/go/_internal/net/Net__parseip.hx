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
function _parseIP(_s:go.GoString):{ var _0 : go.GoArray<go.GoUInt8>; var _1 : Bool; } {
        var __tmp__ = go._internal.net.netip.Netip_parseaddr.parseAddr(_s?.__copy__()), _ip:go._internal.net.netip.Netip_addr.Addr = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L503"
        if (((_err != null) || (_ip.zone() != (go.Go.str() : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L504"
            return { _0 : (new go.GoArray<go.GoUInt8>(16, 16, ...[]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__(), _1 : false };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/ip.go#L506"
        return { _0 : _ip.as16()?.__copy__(), _1 : true };
    }
