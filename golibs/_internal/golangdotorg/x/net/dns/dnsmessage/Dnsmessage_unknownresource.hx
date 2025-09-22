package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_unknownresource_static_extension.UnknownResource_static_extension) @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_unknownresource_static_extension.UnknownResource_static_extension) class UnknownResource {
    public var type : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_ = ((0 : go.GoUInt16) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_);
    public var data : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?type:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_, ?data:go.Slice<go.GoUInt8>) {
        if (type != null) this.type = type;
        if (data != null) this.data = data;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "type", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_type_dottype_.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_type_dotType_ }, optional : false }, { name : "data", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new UnknownResource(type, data);
    }
}
