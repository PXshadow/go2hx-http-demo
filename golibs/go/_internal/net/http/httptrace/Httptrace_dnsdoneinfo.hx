package go._internal.net.http.httptrace;
import go._internal.context.Context;
import go._internal.reflect.Reflect;
@:structInit @:using(go._internal.net.http.httptrace.Httptrace_dnsdoneinfo_static_extension.DNSDoneInfo_static_extension) @:using(go._internal.net.http.httptrace.Httptrace_dnsdoneinfo_static_extension.DNSDoneInfo_static_extension) class DNSDoneInfo {
    public var addrs : go.Slice<go._internal.net.Net_ipaddr.IPAddr> = (null : go.Slice<go._internal.net.Net_ipaddr.IPAddr>);
    public var err : go.Error = (null : go.Error);
    public var coalesced : Bool = false;
    public function new(?addrs:go.Slice<go._internal.net.Net_ipaddr.IPAddr>, ?err:go.Error, ?coalesced:Bool) {
        if (addrs != null) this.addrs = addrs;
        if (err != null) this.err = err;
        if (coalesced != null) this.coalesced = coalesced;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "addrs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr }) }, optional : false }, { name : "err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "coalesced", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new DNSDoneInfo(addrs, err, coalesced);
    }
}
