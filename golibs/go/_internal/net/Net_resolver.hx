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
@:structInit @:using(go._internal.net.Net_resolver_static_extension.Resolver_static_extension) @:using(go._internal.net.Net_resolver_static_extension.Resolver_static_extension) class Resolver {
    public var preferGo : Bool = false;
    public var strictErrors : Bool = false;
    public var dial : (go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } = null;
    public var _lookupGroup : go._internal.internal.singleflight.Singleflight_group.Group = ({} : go._internal.internal.singleflight.Singleflight_group.Group);
    public function new(?preferGo:Bool, ?strictErrors:Bool, ?dial:(go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; }, ?_lookupGroup:go._internal.internal.singleflight.Singleflight_group.Group) {
        if (preferGo != null) this.preferGo = preferGo;
        if (strictErrors != null) this.strictErrors = strictErrors;
        if (dial != null) this.dial = dial;
        if (_lookupGroup != null) this._lookupGroup = _lookupGroup;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "preferGo", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "strictErrors", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "dial", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "_lookupGroup", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotsingleflightdotsingleflight_groupdotgroup.__type__godot_internaldotinternaldotsingleflightdotSingleflight_groupdotGroup }, optional : false }])));
    public function __copy__() {
        return new Resolver(preferGo, strictErrors, dial, _lookupGroup);
    }
}
