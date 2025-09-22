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
@:structInit @:using(go._internal.crypto.x509.X509_t_tbscertificaterequest_static_extension.T_tbsCertificateRequest_static_extension) @:using(go._internal.crypto.x509.X509_t_tbscertificaterequest_static_extension.T_tbsCertificateRequest_static_extension) class T_tbsCertificateRequest {
    public var raw : go._internal.encoding.asn1.Asn1_rawcontent.RawContent = (new go._internal.encoding.asn1.Asn1_rawcontent.RawContent(0, 0) : go._internal.encoding.asn1.Asn1_rawcontent.RawContent);
    public var version : go.GoInt = 0;
    public var subject : go._internal.encoding.asn1.Asn1_rawvalue.RawValue = ({} : go._internal.encoding.asn1.Asn1_rawvalue.RawValue);
    public var publicKey : go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo = ({} : go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo);
    @:tag("`asn1:\"tag:0\"`")
    public var rawAttributes : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue> = (null : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>);
    public function new(?raw:go._internal.encoding.asn1.Asn1_rawcontent.RawContent, ?version:go.GoInt, ?subject:go._internal.encoding.asn1.Asn1_rawvalue.RawValue, ?publicKey:go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo, ?rawAttributes:go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>) {
        if (raw != null) this.raw = raw;
        if (version != null) this.version = version;
        if (subject != null) this.subject = subject;
        if (publicKey != null) this.publicKey = publicKey;
        if (rawAttributes != null) this.rawAttributes = rawAttributes;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "raw", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawcontentdotrawcontent.__type__godot_internaldotencodingdotasn1dotAsn1_rawcontentdotRawContent }, optional : false }, { name : "version", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "subject", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue }, optional : false }, { name : "publicKey", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_publickeyinfodott_publickeyinfo.__type__godot_internaldotcryptodotx509dotX509_t_publickeyinfodotT_publicKeyInfo }, optional : false }, { name : "rawAttributes", embedded : false, tag : "`asn1:\"tag:0\"`", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue }) }, optional : false }])));
    public function __copy__() {
        return new T_tbsCertificateRequest(raw, version, subject, publicKey, rawAttributes);
    }
}
