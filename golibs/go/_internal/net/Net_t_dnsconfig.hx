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
@:structInit @:using(go._internal.net.Net_t_dnsconfig_static_extension.T_dnsConfig_static_extension) @:using(go._internal.net.Net_t_dnsconfig_static_extension.T_dnsConfig_static_extension) class T_dnsConfig {
    public var _servers : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var _search : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var _ndots : go.GoInt = 0;
    public var _timeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var _attempts : go.GoInt = 0;
    public var _rotate : Bool = false;
    public var _unknownOpt : Bool = false;
    public var _lookup : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var _err : go.Error = (null : go.Error);
    public var _mtime : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var _soffset : go.GoUInt32 = 0;
    public var _singleRequest : Bool = false;
    public var _useTCP : Bool = false;
    public var _trustAD : Bool = false;
    public var _noReload : Bool = false;
    public function new(?_servers:go.Slice<go.GoString>, ?_search:go.Slice<go.GoString>, ?_ndots:go.GoInt, ?_timeout:go._internal.time.Time_duration.Duration, ?_attempts:go.GoInt, ?_rotate:Bool, ?_unknownOpt:Bool, ?_lookup:go.Slice<go.GoString>, ?_err:go.Error, ?_mtime:go._internal.time.Time_time.Time, ?_soffset:go.GoUInt32, ?_singleRequest:Bool, ?_useTCP:Bool, ?_trustAD:Bool, ?_noReload:Bool) {
        if (_servers != null) this._servers = _servers;
        if (_search != null) this._search = _search;
        if (_ndots != null) this._ndots = _ndots;
        if (_timeout != null) this._timeout = _timeout;
        if (_attempts != null) this._attempts = _attempts;
        if (_rotate != null) this._rotate = _rotate;
        if (_unknownOpt != null) this._unknownOpt = _unknownOpt;
        if (_lookup != null) this._lookup = _lookup;
        if (_err != null) this._err = _err;
        if (_mtime != null) this._mtime = _mtime;
        if (_soffset != null) this._soffset = _soffset;
        if (_singleRequest != null) this._singleRequest = _singleRequest;
        if (_useTCP != null) this._useTCP = _useTCP;
        if (_trustAD != null) this._trustAD = _trustAD;
        if (_noReload != null) this._noReload = _noReload;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_servers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "_search", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "_ndots", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_timeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "_attempts", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_rotate", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_unknownOpt", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_lookup", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_mtime", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false },
{ name : "_soffset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_singleRequest", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_useTCP", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_trustAD", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_noReload", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_dnsConfig(
_servers,
_search,
_ndots,
_timeout,
_attempts,
_rotate,
_unknownOpt,
_lookup,
_err,
_mtime,
_soffset,
_singleRequest,
_useTCP,
_trustAD,
_noReload);
    }
}
