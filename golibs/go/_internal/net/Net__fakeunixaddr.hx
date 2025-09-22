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
function _fakeUnixAddr(_sotype:go.GoInt, _addr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):go.Ref<go._internal.net.Net_unixaddr.UnixAddr> {
        var _net:go.GoString = ("" : go.GoString), _name:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L92"
        if (({
            final value = _addr;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            _name = (@:checkr _addr ?? throw "null pointer dereference").name?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L95"
        {
            final __value__ = _sotype;
            if (__value__ == ((2 : go.GoInt))) {
                _net = ("unixgram" : go.GoString);
            } else if (__value__ == ((4 : go.GoInt))) {
                _net = ("unixpacket" : go.GoString);
            } else {
                _net = ("unix" : go.GoString);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L103"
        return (go.Go.setRef(({ net : _net?.__copy__(), name : _name?.__copy__() } : go._internal.net.Net_unixaddr.UnixAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr })) : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>);
    }
