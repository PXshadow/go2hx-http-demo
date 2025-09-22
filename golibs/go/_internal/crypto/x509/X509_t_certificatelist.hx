package go._internal.crypto.x509;
import go._internal.crypto.des.Des;
import go._internal.crypto.aes.Aes;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.utf16.Utf16;
import go._internal.fmt.Fmt;
import go._internal.bytes.Bytes;
import go._internal.encoding.asn1.Asn1;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.net.url.Url;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.encoding.hex.Hex;
import go._internal.crypto.cipher.Cipher;
import go._internal.io.Io;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.crypto.rsa.Rsa;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.sha1.Sha1;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.md5.Md5;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
@:structInit @:using(go._internal.crypto.x509.X509_t_certificatelist_static_extension.T_certificateList_static_extension) @:using(go._internal.crypto.x509.X509_t_certificatelist_static_extension.T_certificateList_static_extension) class T_certificateList {
    public var tBSCertList : go._internal.crypto.x509.X509_t_tbscertificatelist.T_tbsCertificateList = ({} : go._internal.crypto.x509.X509_t_tbscertificatelist.T_tbsCertificateList);
    public var signatureAlgorithm : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
    public var signatureValue : go._internal.encoding.asn1.Asn1_bitstring.BitString = ({} : go._internal.encoding.asn1.Asn1_bitstring.BitString);
    public function new(?tBSCertList:go._internal.crypto.x509.X509_t_tbscertificatelist.T_tbsCertificateList, ?signatureAlgorithm:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier, ?signatureValue:go._internal.encoding.asn1.Asn1_bitstring.BitString) {
        if (tBSCertList != null) this.tBSCertList = tBSCertList;
        if (signatureAlgorithm != null) this.signatureAlgorithm = signatureAlgorithm;
        if (signatureValue != null) this.signatureValue = signatureValue;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "tBSCertList", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_tbscertificatelistdott_tbscertificatelist.__type__godot_internaldotcryptodotx509dotX509_t_tbscertificatelistdotT_tbsCertificateList }, optional : false }, { name : "signatureAlgorithm", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_algorithmidentifierdotalgorithmidentifier.__type__godot_internaldotcryptodotx509dotpkixdotPkix_algorithmidentifierdotAlgorithmIdentifier }, optional : false }, { name : "signatureValue", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString }, optional : false }])));
    public function __copy__() {
        return new T_certificateList(tBSCertList, signatureAlgorithm, signatureValue);
    }
}
