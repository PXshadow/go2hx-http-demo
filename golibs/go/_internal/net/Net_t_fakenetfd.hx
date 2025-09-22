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
@:structInit @:using(go._internal.net.Net_t_fakenetfd_static_extension.T_fakeNetFD_static_extension) @:using(go._internal.net.Net_t_fakenetfd_static_extension.T_fakeNetFD_static_extension) class T_fakeNetFD {
    public var _listener : go._internal.net.Net_t_fakenetaddr.T_fakeNetAddr = ({} : go._internal.net.Net_t_fakenetaddr.T_fakeNetAddr);
    public var _r : go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe> = (null : go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe>);
    public var _w : go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe> = (null : go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe>);
    public var _incoming : go.Chan<go.Ref<go._internal.net.Net_t_netfd.T_netFD>> = (null : go.Chan<go.Ref<go._internal.net.Net_t_netfd.T_netFD>>);
    public var _closedMu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _closed : Bool = false;
    public function new(?_listener:go._internal.net.Net_t_fakenetaddr.T_fakeNetAddr, ?_r:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe>, ?_w:go.Ref<go._internal.net.Net_t_bufferedpipe.T_bufferedPipe>, ?_incoming:go.Chan<go.Ref<go._internal.net.Net_t_netfd.T_netFD>>, ?_closedMu:go._internal.sync.Sync_mutex.Mutex, ?_closed:Bool) {
        if (_listener != null) this._listener = _listener;
        if (_r != null) this._r = _r;
        if (_w != null) this._w = _w;
        if (_incoming != null) this._incoming = _incoming;
        if (_closedMu != null) this._closedMu = _closedMu;
        if (_closed != null) this._closed = _closed;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_listener", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_fakenetaddrdott_fakenetaddr.__type__godot_internaldotnetdotNet_t_fakenetaddrdotT_fakeNetAddr }, optional : false }, { name : "_r", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_bufferedpipedott_bufferedpipe.__type__godot_internaldotnetdotNet_t_bufferedpipedotT_bufferedPipe }) }, optional : false }, { name : "_w", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_bufferedpipedott_bufferedpipe.__type__godot_internaldotnetdotNet_t_bufferedpipedotT_bufferedPipe }) }, optional : false }, { name : "_incoming", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_netfddott_netfd.__type__godot_internaldotnetdotNet_t_netfddotT_netFD }) }) }, optional : false }, { name : "_closedMu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_closed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_fakeNetFD(_listener, _r, _w, _incoming, _closedMu, _closed);
    }
}
