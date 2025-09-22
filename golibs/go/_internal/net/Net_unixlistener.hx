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
@:structInit @:using(go._internal.net.Net_unixlistener_static_extension.UnixListener_static_extension) @:using(go._internal.net.Net_unixlistener_static_extension.UnixListener_static_extension) class UnixListener {
    public var _fd : go.Ref<go._internal.net.Net_t_netfd.T_netFD> = (null : go.Ref<go._internal.net.Net_t_netfd.T_netFD>);
    public var _path : go.GoString = "";
    public var _unlink : Bool = false;
    public var _unlinkOnce : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public function new(?_fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD>, ?_path:go.GoString, ?_unlink:Bool, ?_unlinkOnce:go._internal.sync.Sync_once.Once) {
        if (_fd != null) this._fd = _fd;
        if (_path != null) this._path = _path;
        if (_unlink != null) this._unlink = _unlink;
        if (_unlinkOnce != null) this._unlinkOnce = _unlinkOnce;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_fd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_netfddott_netfd.__type__godot_internaldotnetdotNet_t_netfddotT_netFD }) }, optional : false }, { name : "_path", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_unlink", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_unlinkOnce", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false }])));
    public function __copy__() {
        return new UnixListener(_fd, _path, _unlink, _unlinkOnce);
    }
}
