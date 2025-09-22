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
@:structInit @:using(go._internal.net.Net_t_ipstackcapabilities_static_extension.T_ipStackCapabilities_static_extension) @:using(go._internal.net.Net_t_ipstackcapabilities_static_extension.T_ipStackCapabilities_static_extension) class T_ipStackCapabilities {
    @:embedded
    public var once : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _ipv4Enabled : Bool = false;
    public var _ipv6Enabled : Bool = false;
    public var _ipv4MappedIPv6Enabled : Bool = false;
    public function new(?once:go._internal.sync.Sync_once.Once, ?_ipv4Enabled:Bool, ?_ipv6Enabled:Bool, ?_ipv4MappedIPv6Enabled:Bool) {
        if (once != null) this.once = once;
        if (_ipv4Enabled != null) this._ipv4Enabled = _ipv4Enabled;
        if (_ipv6Enabled != null) this._ipv6Enabled = _ipv6Enabled;
        if (_ipv4MappedIPv6Enabled != null) this._ipv4MappedIPv6Enabled = _ipv4MappedIPv6Enabled;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "once", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false }, { name : "_ipv4Enabled", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_ipv6Enabled", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_ipv4MappedIPv6Enabled", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public var do_(get, never) : (() -> Void) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_do_():(() -> Void) -> Void return @:check32 this.once.do_;
    public var _doSlow(get, never) : (() -> Void) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__doSlow():(() -> Void) -> Void return @:check32 this.once._doSlow;
    public function __copy__() {
        return new T_ipStackCapabilities(once, _ipv4Enabled, _ipv6Enabled, _ipv4MappedIPv6Enabled);
    }
}
