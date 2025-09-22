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
function _lookupIPReturn(_addrsi:go.AnyInterface, _err:go.Error, _shared:Bool):{ var _0 : go.Slice<go._internal.net.Net_ipaddr.IPAddr>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L387"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L388"
            return { _0 : (null : go.Slice<go._internal.net.Net_ipaddr.IPAddr>), _1 : _err };
        };
        var _addrs = (go.Go.typeAssert(_addrsi, go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Slice<go._internal.net.Net_ipaddr.IPAddr>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L391"
        if (_shared) {
            var _clone = (new go.Slice<go._internal.net.Net_ipaddr.IPAddr>((_addrs.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_addrs.length : go.GoInt).toBasic() > 0 ? (_addrs.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.net.Net_ipaddr.IPAddr)]) : go.Slice<go._internal.net.Net_ipaddr.IPAddr>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L393"
            _clone.__copyTo__(_addrs);
            _addrs = _clone;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/lookup.go#L396"
        return { _0 : _addrs, _1 : (null : go.Error) };
    }
