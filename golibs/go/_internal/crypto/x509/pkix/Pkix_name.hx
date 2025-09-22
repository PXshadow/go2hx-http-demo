package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.crypto.x509.pkix.Pkix_name_static_extension.Name_static_extension) @:using(go._internal.crypto.x509.pkix.Pkix_name_static_extension.Name_static_extension) class Name {
    public var country : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var organization : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var organizationalUnit : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var locality : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var province : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var streetAddress : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var postalCode : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var serialNumber : go.GoString = "";
    public var commonName : go.GoString = "";
    public var names : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>);
    public var extraNames : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>);
    public function new(?country:go.Slice<go.GoString>, ?organization:go.Slice<go.GoString>, ?organizationalUnit:go.Slice<go.GoString>, ?locality:go.Slice<go.GoString>, ?province:go.Slice<go.GoString>, ?streetAddress:go.Slice<go.GoString>, ?postalCode:go.Slice<go.GoString>, ?serialNumber:go.GoString, ?commonName:go.GoString, ?names:go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>, ?extraNames:go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>) {
        if (country != null) this.country = country;
        if (organization != null) this.organization = organization;
        if (organizationalUnit != null) this.organizationalUnit = organizationalUnit;
        if (locality != null) this.locality = locality;
        if (province != null) this.province = province;
        if (streetAddress != null) this.streetAddress = streetAddress;
        if (postalCode != null) this.postalCode = postalCode;
        if (serialNumber != null) this.serialNumber = serialNumber;
        if (commonName != null) this.commonName = commonName;
        if (names != null) this.names = names;
        if (extraNames != null) this.extraNames = extraNames;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "country", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "organization", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "organizationalUnit", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "locality", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "province", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "streetAddress", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "postalCode", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "serialNumber", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "commonName", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "names", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_attributetypeandvaluedotattributetypeandvalue.__type__godot_internaldotcryptodotx509dotpkixdotPkix_attributetypeandvaluedotAttributeTypeAndValue }) }, optional : false },
{ name : "extraNames", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_attributetypeandvaluedotattributetypeandvalue.__type__godot_internaldotcryptodotx509dotpkixdotPkix_attributetypeandvaluedotAttributeTypeAndValue }) }, optional : false }])));
    public function __copy__() {
        return new Name(
country,
organization,
organizationalUnit,
locality,
province,
streetAddress,
postalCode,
serialNumber,
commonName,
names,
extraNames);
    }
}
