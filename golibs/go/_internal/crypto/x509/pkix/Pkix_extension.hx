package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.crypto.x509.pkix.Pkix_extension_static_extension.Extension_static_extension) @:using(go._internal.crypto.x509.pkix.Pkix_extension_static_extension.Extension_static_extension) class Extension {
    public var id : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
    @:tag("`asn1:\"optional\"`")
    public var critical : Bool = false;
    public var value : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?id:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier, ?critical:Bool, ?value:go.Slice<go.GoUInt8>) {
        if (id != null) this.id = id;
        if (critical != null) this.critical = critical;
        if (value != null) this.value = value;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "id", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }, optional : false }, { name : "critical", embedded : false, tag : "`asn1:\"optional\"`", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Extension(id, critical, value);
    }
}
