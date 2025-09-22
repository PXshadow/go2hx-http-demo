package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option_static_extension.Option_static_extension) @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option_static_extension.Option_static_extension) class Option {
    public var code : go.GoUInt16 = 0;
    public var data : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?code:go.GoUInt16, ?data:go.Slice<go.GoUInt8>) {
        if (code != null) this.code = code;
        if (data != null) this.data = data;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "code", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "data", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Option(code, data);
    }
}
