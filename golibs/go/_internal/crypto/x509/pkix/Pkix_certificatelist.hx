package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.crypto.x509.pkix.Pkix_certificatelist_static_extension.CertificateList_static_extension) @:using(go._internal.crypto.x509.pkix.Pkix_certificatelist_static_extension.CertificateList_static_extension) class CertificateList {
    public var tBSCertList : go._internal.crypto.x509.pkix.Pkix_tbscertificatelist.TBSCertificateList = ({} : go._internal.crypto.x509.pkix.Pkix_tbscertificatelist.TBSCertificateList);
    public var signatureAlgorithm : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
    public var signatureValue : go._internal.encoding.asn1.Asn1_bitstring.BitString = ({} : go._internal.encoding.asn1.Asn1_bitstring.BitString);
    public function new(?tBSCertList:go._internal.crypto.x509.pkix.Pkix_tbscertificatelist.TBSCertificateList, ?signatureAlgorithm:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier, ?signatureValue:go._internal.encoding.asn1.Asn1_bitstring.BitString) {
        if (tBSCertList != null) this.tBSCertList = tBSCertList;
        if (signatureAlgorithm != null) this.signatureAlgorithm = signatureAlgorithm;
        if (signatureValue != null) this.signatureValue = signatureValue;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "tBSCertList", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_tbscertificatelistdottbscertificatelist.__type__godot_internaldotcryptodotx509dotpkixdotPkix_tbscertificatelistdotTBSCertificateList }, optional : false }, { name : "signatureAlgorithm", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_algorithmidentifierdotalgorithmidentifier.__type__godot_internaldotcryptodotx509dotpkixdotPkix_algorithmidentifierdotAlgorithmIdentifier }, optional : false }, { name : "signatureValue", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString }, optional : false }])));
    public function __copy__() {
        return new CertificateList(tBSCertList, signatureAlgorithm, signatureValue);
    }
}
