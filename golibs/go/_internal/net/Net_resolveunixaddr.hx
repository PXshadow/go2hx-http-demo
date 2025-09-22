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
function resolveUnixAddr(_network:go.GoString, _address:go.GoString):{ var _0 : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L58"
        {
            final __value__ = _network;
            if (__value__ == (("unix" : go.GoString)) || __value__ == (("unixgram" : go.GoString)) || __value__ == (("unixpacket" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L60"
                return { _0 : (go.Go.setRef(({ name : _address?.__copy__(), net : _network?.__copy__() } : go._internal.net.Net_unixaddr.UnixAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr })) : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>), _1 : (null : go.Error) };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L62"
                return { _0 : null, _1 : go.Go.asInterface((_network : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) };
            };
        };
    }
