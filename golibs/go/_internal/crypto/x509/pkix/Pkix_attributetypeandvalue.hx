package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue_static_extension.AttributeTypeAndValue_static_extension) @:using(go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue_static_extension.AttributeTypeAndValue_static_extension) class AttributeTypeAndValue {
    public var type : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
    public var value : go.AnyInterface = (null : go.AnyInterface);
    public function new(?type:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier, ?value:go.AnyInterface) {
        if (type != null) this.type = type;
        if (value != null) this.value = value;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "type", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }, optional : false }, { name : "value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }])));
    public function __copy__() {
        return new AttributeTypeAndValue(type, value);
    }
}
