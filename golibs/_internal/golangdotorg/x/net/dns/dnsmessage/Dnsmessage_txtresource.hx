package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource_static_extension.TXTResource_static_extension) @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource_static_extension.TXTResource_static_extension) class TXTResource {
    public var tXT : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public function new(?tXT:go.Slice<go.GoString>) {
        if (tXT != null) this.tXT = tXT;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "tXT", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }])));
    public function __copy__() {
        return new TXTResource(tXT);
    }
}
