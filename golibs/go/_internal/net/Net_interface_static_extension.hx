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
@:keep @:allow(go._internal.net.Net.Interface_asInterface) class Interface_static_extension {
    @:keep
    @:tdfield
    static public function multicastAddrs( _ifi:go.Ref<go._internal.net.Net_interface.Interface>):{ var _0 : go.Slice<go._internal.net.Net_addr.Addr>; var _1 : go.Error; } {
        @:recv var _ifi:go.Ref<go._internal.net.Net_interface.Interface> = _ifi;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L91"
        if (({
            final value = _ifi;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L92"
            return { _0 : (null : go.Slice<go._internal.net.Net_addr.Addr>), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("route" : go.GoString), net : ("ip+net" : go.GoString), source : (null : go._internal.net.Net_addr.Addr), addr : (null : go._internal.net.Net_addr.Addr), err : go._internal.net.Net__errinvalidinterface._errInvalidInterface } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var __tmp__ = go._internal.net.Net__interfacemulticastaddrtable._interfaceMulticastAddrTable(_ifi), _ifat:go.Slice<go._internal.net.Net_addr.Addr> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L95"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("route" : go.GoString), net : ("ip+net" : go.GoString), source : (null : go._internal.net.Net_addr.Addr), addr : (null : go._internal.net.Net_addr.Addr), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L98"
        return { _0 : _ifat, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function addrs( _ifi:go.Ref<go._internal.net.Net_interface.Interface>):{ var _0 : go.Slice<go._internal.net.Net_addr.Addr>; var _1 : go.Error; } {
        @:recv var _ifi:go.Ref<go._internal.net.Net_interface.Interface> = _ifi;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L78"
        if (({
            final value = _ifi;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L79"
            return { _0 : (null : go.Slice<go._internal.net.Net_addr.Addr>), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("route" : go.GoString), net : ("ip+net" : go.GoString), source : (null : go._internal.net.Net_addr.Addr), addr : (null : go._internal.net.Net_addr.Addr), err : go._internal.net.Net__errinvalidinterface._errInvalidInterface } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var __tmp__ = go._internal.net.Net__interfaceaddrtable._interfaceAddrTable(_ifi), _ifat:go.Slice<go._internal.net.Net_addr.Addr> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L82"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("route" : go.GoString), net : ("ip+net" : go.GoString), source : (null : go._internal.net.Net_addr.Addr), addr : (null : go._internal.net.Net_addr.Addr), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L85"
        return { _0 : _ifat, _1 : _err };
    }
}
