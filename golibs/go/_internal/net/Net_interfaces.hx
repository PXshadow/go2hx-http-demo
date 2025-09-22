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
function interfaces():{ var _0 : go.Slice<go._internal.net.Net_interface.Interface>; var _1 : go.Error; } {
        var __tmp__ = go._internal.net.Net__interfacetable._interfaceTable((0 : go.GoInt)), _ift:go.Slice<go._internal.net.Net_interface.Interface> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L104"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L105"
            return { _0 : (null : go.Slice<go._internal.net.Net_interface.Interface>), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("route" : go.GoString), net : ("ip+net" : go.GoString), source : (null : go._internal.net.Net_addr.Addr), addr : (null : go._internal.net.Net_addr.Addr), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L107"
        if ((_ift.length) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L108"
            go._internal.net.Net__zonecache._zoneCache._update(_ift, false);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L110"
        return { _0 : _ift, _1 : (null : go.Error) };
    }
