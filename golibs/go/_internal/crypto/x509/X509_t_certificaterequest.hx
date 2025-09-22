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
@:structInit @:using(go._internal.crypto.x509.X509_t_certificaterequest_static_extension.T_certificateRequest_static_extension) @:using(go._internal.crypto.x509.X509_t_certificaterequest_static_extension.T_certificateRequest_static_extension) class T_certificateRequest {
    public var raw : go._internal.encoding.asn1.Asn1_rawcontent.RawContent = (new go._internal.encoding.asn1.Asn1_rawcontent.RawContent(0, 0) : go._internal.encoding.asn1.Asn1_rawcontent.RawContent);
    public var tBSCSR : go._internal.crypto.x509.X509_t_tbscertificaterequest.T_tbsCertificateRequest = ({} : go._internal.crypto.x509.X509_t_tbscertificaterequest.T_tbsCertificateRequest);
    public var signatureAlgorithm : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
    public var signatureValue : go._internal.encoding.asn1.Asn1_bitstring.BitString = ({} : go._internal.encoding.asn1.Asn1_bitstring.BitString);
    public function new(?raw:go._internal.encoding.asn1.Asn1_rawcontent.RawContent, ?tBSCSR:go._internal.crypto.x509.X509_t_tbscertificaterequest.T_tbsCertificateRequest, ?signatureAlgorithm:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier, ?signatureValue:go._internal.encoding.asn1.Asn1_bitstring.BitString) {
        if (raw != null) this.raw = raw;
        if (tBSCSR != null) this.tBSCSR = tBSCSR;
        if (signatureAlgorithm != null) this.signatureAlgorithm = signatureAlgorithm;
        if (signatureValue != null) this.signatureValue = signatureValue;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "raw", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawcontentdotrawcontent.__type__godot_internaldotencodingdotasn1dotAsn1_rawcontentdotRawContent }, optional : false }, { name : "tBSCSR", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_tbscertificaterequestdott_tbscertificaterequest.__type__godot_internaldotcryptodotx509dotX509_t_tbscertificaterequestdotT_tbsCertificateRequest }, optional : false }, { name : "signatureAlgorithm", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_algorithmidentifierdotalgorithmidentifier.__type__godot_internaldotcryptodotx509dotpkixdotPkix_algorithmidentifierdotAlgorithmIdentifier }, optional : false }, { name : "signatureValue", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString }, optional : false }])));
    public function __copy__() {
        return new T_certificateRequest(raw, tBSCSR, signatureAlgorithm, signatureValue);
    }
}
