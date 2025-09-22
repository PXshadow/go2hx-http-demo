package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresource_static_extension.AResource_static_extension) @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresource_static_extension.AResource_static_extension) class AResource {
    public var a : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
    public function new(?a:go.GoArray<go.GoUInt8>) {
        if (a != null) this.a = a;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "a", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 4) }, optional : false }])));
    public function __copy__() {
        return new AResource(a);
    }
}
