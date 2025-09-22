package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name_static_extension.Name_static_extension) @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name_static_extension.Name_static_extension) class Name {
    public var data : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(255, 255).__setNumber32__();
    public var length_ : go.GoUInt8 = 0;
    public function new(?data:go.GoArray<go.GoUInt8>, ?length_:go.GoUInt8) {
        if (data != null) this.data = data;
        if (length_ != null) this.length_ = length_;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "data", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 255) }, optional : false }, { name : "length_", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }])));
    public function __copy__() {
        return new Name(data, length_);
    }
}
