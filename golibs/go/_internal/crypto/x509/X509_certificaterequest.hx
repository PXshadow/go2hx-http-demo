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
@:structInit @:using(go._internal.crypto.x509.X509_certificaterequest_static_extension.CertificateRequest_static_extension) @:using(go._internal.crypto.x509.X509_certificaterequest_static_extension.CertificateRequest_static_extension) class CertificateRequest {
    public var raw : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var rawTBSCertificateRequest : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var rawSubjectPublicKeyInfo : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var rawSubject : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var version : go.GoInt = 0;
    public var signature : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var signatureAlgorithm : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm = ((0 : go.GoInt) : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
    public var publicKeyAlgorithm : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm = ((0 : go.GoInt) : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
    public var publicKey : go.AnyInterface = (null : go.AnyInterface);
    public var subject : go._internal.crypto.x509.pkix.Pkix_name.Name = ({} : go._internal.crypto.x509.pkix.Pkix_name.Name);
    public var attributes : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset.AttributeTypeAndValueSET> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset.AttributeTypeAndValueSET>);
    public var extensions : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
    public var extraExtensions : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
    public var dNSNames : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var emailAddresses : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var iPAddresses : go.Slice<go._internal.net.Net_ip.IP> = (null : go.Slice<go._internal.net.Net_ip.IP>);
    public var uRIs : go.Slice<go.Ref<go._internal.net.url.Url_url.URL>> = (null : go.Slice<go.Ref<go._internal.net.url.Url_url.URL>>);
    public function new(?raw:go.Slice<go.GoUInt8>, ?rawTBSCertificateRequest:go.Slice<go.GoUInt8>, ?rawSubjectPublicKeyInfo:go.Slice<go.GoUInt8>, ?rawSubject:go.Slice<go.GoUInt8>, ?version:go.GoInt, ?signature:go.Slice<go.GoUInt8>, ?signatureAlgorithm:go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm, ?publicKeyAlgorithm:go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm, ?publicKey:go.AnyInterface, ?subject:go._internal.crypto.x509.pkix.Pkix_name.Name, ?attributes:go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset.AttributeTypeAndValueSET>, ?extensions:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>, ?extraExtensions:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>, ?dNSNames:go.Slice<go.GoString>, ?emailAddresses:go.Slice<go.GoString>, ?iPAddresses:go.Slice<go._internal.net.Net_ip.IP>, ?uRIs:go.Slice<go.Ref<go._internal.net.url.Url_url.URL>>) {
        if (raw != null) this.raw = raw;
        if (rawTBSCertificateRequest != null) this.rawTBSCertificateRequest = rawTBSCertificateRequest;
        if (rawSubjectPublicKeyInfo != null) this.rawSubjectPublicKeyInfo = rawSubjectPublicKeyInfo;
        if (rawSubject != null) this.rawSubject = rawSubject;
        if (version != null) this.version = version;
        if (signature != null) this.signature = signature;
        if (signatureAlgorithm != null) this.signatureAlgorithm = signatureAlgorithm;
        if (publicKeyAlgorithm != null) this.publicKeyAlgorithm = publicKeyAlgorithm;
        if (publicKey != null) this.publicKey = publicKey;
        if (subject != null) this.subject = subject;
        if (attributes != null) this.attributes = attributes;
        if (extensions != null) this.extensions = extensions;
        if (extraExtensions != null) this.extraExtensions = extraExtensions;
        if (dNSNames != null) this.dNSNames = dNSNames;
        if (emailAddresses != null) this.emailAddresses = emailAddresses;
        if (iPAddresses != null) this.iPAddresses = iPAddresses;
        if (uRIs != null) this.uRIs = uRIs;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "raw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "rawTBSCertificateRequest", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "rawSubjectPublicKeyInfo", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "rawSubject", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "version", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "signature", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "signatureAlgorithm", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_signaturealgorithmdotsignaturealgorithm.__type__godot_internaldotcryptodotx509dotX509_signaturealgorithmdotSignatureAlgorithm }, optional : false },
{ name : "publicKeyAlgorithm", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_publickeyalgorithmdotpublickeyalgorithm.__type__godot_internaldotcryptodotx509dotX509_publickeyalgorithmdotPublicKeyAlgorithm }, optional : false },
{ name : "publicKey", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false },
{ name : "subject", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_namedotname.__type__godot_internaldotcryptodotx509dotpkixdotPkix_namedotName }, optional : false },
{ name : "attributes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_attributetypeandvaluesetdotattributetypeandvalueset.__type__godot_internaldotcryptodotx509dotpkixdotPkix_attributetypeandvaluesetdotAttributeTypeAndValueSET }) }, optional : false },
{ name : "extensions", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) }, optional : false },
{ name : "extraExtensions", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) }, optional : false },
{ name : "dNSNames", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "emailAddresses", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "iPAddresses", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipdotip.__type__godot_internaldotnetdotNet_ipdotIP }) }, optional : false },
{ name : "uRIs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL }) }) }, optional : false }])));
    public function __copy__() {
        return new CertificateRequest(
raw,
rawTBSCertificateRequest,
rawSubjectPublicKeyInfo,
rawSubject,
version,
signature,
signatureAlgorithm,
publicKeyAlgorithm,
publicKey,
subject,
attributes,
extensions,
extraExtensions,
dNSNames,
emailAddresses,
iPAddresses,
uRIs);
    }
}
