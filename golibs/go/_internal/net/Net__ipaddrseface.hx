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
function _ipAddrsEface(_addrs:go.Slice<go._internal.net.Net_ipaddr.IPAddr>):go.Slice<go.AnyInterface> {
        var _s = (new go.Slice<go.AnyInterface>((_addrs.length : go.GoInt).toBasic(), 0) : go.Slice<go.AnyInterface>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L402"
        if (_addrs != null) for (_i => _v in _addrs) {
            _s[(_i : go.GoInt)] = new go.AnyInterface(go.Go.asInterface(_v, _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L405"
        return _s;
    }
