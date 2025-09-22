package go._internal.net.http.httptrace;
import go._internal.context.Context;
import go._internal.reflect.Reflect;
@:structInit @:using(go._internal.net.http.httptrace.Httptrace_dnsstartinfo_static_extension.DNSStartInfo_static_extension) @:using(go._internal.net.http.httptrace.Httptrace_dnsstartinfo_static_extension.DNSStartInfo_static_extension) class DNSStartInfo {
    public var host : go.GoString = "";
    public function new(?host:go.GoString) {
        if (host != null) this.host = host;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "host", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new DNSStartInfo(host);
    }
}
