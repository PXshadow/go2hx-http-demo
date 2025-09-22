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
@:structInit @:using(go._internal.crypto.x509.X509_t_distributionpointname_static_extension.T_distributionPointName_static_extension) @:using(go._internal.crypto.x509.X509_t_distributionpointname_static_extension.T_distributionPointName_static_extension) class T_distributionPointName {
    @:tag("`asn1:\"optional,tag:0\"`")
    public var fullName : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue> = (null : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>);
    @:tag("`asn1:\"optional,tag:1\"`")
    public var relativeName : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence = (new go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence(0, 0) : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence);
    public function new(?fullName:go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>, ?relativeName:go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence) {
        if (fullName != null) this.fullName = fullName;
        if (relativeName != null) this.relativeName = relativeName;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "fullName", embedded : false, tag : "`asn1:\"optional,tag:0\"`", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue }) }, optional : false }, { name : "relativeName", embedded : false, tag : "`asn1:\"optional,tag:1\"`", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_rdnsequencedotrdnsequence.__type__godot_internaldotcryptodotx509dotpkixdotPkix_rdnsequencedotRDNSequence }, optional : false }])));
    public function __copy__() {
        return new T_distributionPointName(fullName, relativeName);
    }
}
