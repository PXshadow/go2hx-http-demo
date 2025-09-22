package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.crypto.x509.pkix.Pkix_algorithmidentifier_static_extension.AlgorithmIdentifier_static_extension) @:using(go._internal.crypto.x509.pkix.Pkix_algorithmidentifier_static_extension.AlgorithmIdentifier_static_extension) class AlgorithmIdentifier {
    public var algorithm : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
    @:tag("`asn1:\"optional\"`")
    public var parameters : go._internal.encoding.asn1.Asn1_rawvalue.RawValue = ({} : go._internal.encoding.asn1.Asn1_rawvalue.RawValue);
    public function new(?algorithm:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier, ?parameters:go._internal.encoding.asn1.Asn1_rawvalue.RawValue) {
        if (algorithm != null) this.algorithm = algorithm;
        if (parameters != null) this.parameters = parameters;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "algorithm", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }, optional : false }, { name : "parameters", embedded : false, tag : "`asn1:\"optional\"`", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue }, optional : false }])));
    public function __copy__() {
        return new AlgorithmIdentifier(algorithm, parameters);
    }
}
