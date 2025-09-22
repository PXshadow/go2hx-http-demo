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
@:structInit @:using(go._internal.crypto.x509.X509_t_distributionpoint_static_extension.T_distributionPoint_static_extension) @:using(go._internal.crypto.x509.X509_t_distributionpoint_static_extension.T_distributionPoint_static_extension) class T_distributionPoint {
    @:tag("`asn1:\"optional,tag:0\"`")
    public var distributionPoint : go._internal.crypto.x509.X509_t_distributionpointname.T_distributionPointName = ({} : go._internal.crypto.x509.X509_t_distributionpointname.T_distributionPointName);
    @:tag("`asn1:\"optional,tag:1\"`")
    public var reason : go._internal.encoding.asn1.Asn1_bitstring.BitString = ({} : go._internal.encoding.asn1.Asn1_bitstring.BitString);
    @:tag("`asn1:\"optional,tag:2\"`")
    public var cRLIssuer : go._internal.encoding.asn1.Asn1_rawvalue.RawValue = ({} : go._internal.encoding.asn1.Asn1_rawvalue.RawValue);
    public function new(?distributionPoint:go._internal.crypto.x509.X509_t_distributionpointname.T_distributionPointName, ?reason:go._internal.encoding.asn1.Asn1_bitstring.BitString, ?cRLIssuer:go._internal.encoding.asn1.Asn1_rawvalue.RawValue) {
        if (distributionPoint != null) this.distributionPoint = distributionPoint;
        if (reason != null) this.reason = reason;
        if (cRLIssuer != null) this.cRLIssuer = cRLIssuer;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "distributionPoint", embedded : false, tag : "`asn1:\"optional,tag:0\"`", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_distributionpointnamedott_distributionpointname.__type__godot_internaldotcryptodotx509dotX509_t_distributionpointnamedotT_distributionPointName }, optional : false }, { name : "reason", embedded : false, tag : "`asn1:\"optional,tag:1\"`", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString }, optional : false }, { name : "cRLIssuer", embedded : false, tag : "`asn1:\"optional,tag:2\"`", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue }, optional : false }])));
    public function __copy__() {
        return new T_distributionPoint(distributionPoint, reason, cRLIssuer);
    }
}
