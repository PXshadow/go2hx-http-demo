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
function _interfaceByIndex(_ift:go.Slice<go._internal.net.Net_interface.Interface>, _index:go.GoInt):{ var _0 : go.Ref<go._internal.net.Net_interface.Interface>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L147"
        if (_ift != null) for (__3 => _ifi in _ift) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L148"
            if (_index == (_ifi.index)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L149"
                return { _0 : (go.Go.setRef(_ifi, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_interfacedotinterface.__type__godot_internaldotnetdotNet_interfacedotInterface })) : go.Ref<go._internal.net.Net_interface.Interface>), _1 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L152"
        return { _0 : null, _1 : go._internal.net.Net__errnosuchinterface._errNoSuchInterface };
    }
