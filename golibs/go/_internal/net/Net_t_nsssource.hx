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
@:structInit @:using(go._internal.net.Net_t_nsssource_static_extension.T_nssSource_static_extension) @:using(go._internal.net.Net_t_nsssource_static_extension.T_nssSource_static_extension) class T_nssSource {
    public var _source : go.GoString = "";
    public var _criteria : go.Slice<go._internal.net.Net_t_nsscriterion.T_nssCriterion> = (null : go.Slice<go._internal.net.Net_t_nsscriterion.T_nssCriterion>);
    public function new(?_source:go.GoString, ?_criteria:go.Slice<go._internal.net.Net_t_nsscriterion.T_nssCriterion>) {
        if (_source != null) this._source = _source;
        if (_criteria != null) this._criteria = _criteria;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_source", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_criteria", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_nsscriteriondott_nsscriterion.__type__godot_internaldotnetdotNet_t_nsscriteriondotT_nssCriterion }) }, optional : false }])));
    public function __copy__() {
        return new T_nssSource(_source, _criteria);
    }
}
