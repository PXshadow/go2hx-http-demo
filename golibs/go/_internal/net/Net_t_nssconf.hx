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
@:structInit @:using(go._internal.net.Net_t_nssconf_static_extension.T_nssConf_static_extension) @:using(go._internal.net.Net_t_nssconf_static_extension.T_nssConf_static_extension) class T_nssConf {
    public var _mtime : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var _err : go.Error = (null : go.Error);
    public var _sources : go.GoMap<go.GoString, go.Slice<go._internal.net.Net_t_nsssource.T_nssSource>> = (null : go.GoMap<go.GoString, go.Slice<go._internal.net.Net_t_nsssource.T_nssSource>>);
    public function new(?_mtime:go._internal.time.Time_time.Time, ?_err:go.Error, ?_sources:go.GoMap<go.GoString, go.Slice<go._internal.net.Net_t_nsssource.T_nssSource>>) {
        if (_mtime != null) this._mtime = _mtime;
        if (_err != null) this._err = _err;
        if (_sources != null) this._sources = _sources;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_mtime", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_sources", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_nsssourcedott_nsssource.__type__godot_internaldotnetdotNet_t_nsssourcedotT_nssSource }) }) }, optional : false }])));
    public function __copy__() {
        return new T_nssConf(_mtime, _err, _sources);
    }
}
