package go._internal.net.http.httptrace;
import go._internal.context.Context;
import go._internal.reflect.Reflect;
@:structInit @:using(go._internal.net.http.httptrace.Httptrace_wroterequestinfo_static_extension.WroteRequestInfo_static_extension) @:using(go._internal.net.http.httptrace.Httptrace_wroterequestinfo_static_extension.WroteRequestInfo_static_extension) class WroteRequestInfo {
    public var err : go.Error = (null : go.Error);
    public function new(?err:go.Error) {
        if (err != null) this.err = err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new WroteRequestInfo(err);
    }
}
