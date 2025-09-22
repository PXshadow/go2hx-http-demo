package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset_static_extension.AttributeTypeAndValueSET_static_extension) @:using(go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset_static_extension.AttributeTypeAndValueSET_static_extension) class AttributeTypeAndValueSET {
    public var type : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
    @:tag("`asn1:\"set\"`")
    public var value : go.Slice<go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>> = (null : go.Slice<go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>>);
    public function new(?type:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier, ?value:go.Slice<go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>>) {
        if (type != null) this.type = type;
        if (value != null) this.value = value;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "type", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }, optional : false }, { name : "value", embedded : false, tag : "`asn1:\"set\"`", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_attributetypeandvaluedotattributetypeandvalue.__type__godot_internaldotcryptodotx509dotpkixdotPkix_attributetypeandvaluedotAttributeTypeAndValue }) }) }, optional : false }])));
    public function __copy__() {
        return new AttributeTypeAndValueSET(type, value);
    }
}
