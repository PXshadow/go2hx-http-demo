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
@:structInit @:using(go._internal.crypto.x509.X509_certificate_static_extension.Certificate_static_extension) @:using(go._internal.crypto.x509.X509_certificate_static_extension.Certificate_static_extension) class Certificate {
    public var raw : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var rawTBSCertificate : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var rawSubjectPublicKeyInfo : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var rawSubject : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var rawIssuer : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var signature : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var signatureAlgorithm : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm = ((0 : go.GoInt) : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
    public var publicKeyAlgorithm : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm = ((0 : go.GoInt) : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
    public var publicKey : go.AnyInterface = (null : go.AnyInterface);
    public var version : go.GoInt = 0;
    public var serialNumber : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var issuer : go._internal.crypto.x509.pkix.Pkix_name.Name = ({} : go._internal.crypto.x509.pkix.Pkix_name.Name);
    public var subject : go._internal.crypto.x509.pkix.Pkix_name.Name = ({} : go._internal.crypto.x509.pkix.Pkix_name.Name);
    public var notBefore : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var notAfter : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var keyUsage : go._internal.crypto.x509.X509_keyusage.KeyUsage = ((0 : go.GoInt) : go._internal.crypto.x509.X509_keyusage.KeyUsage);
    public var extensions : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
    public var extraExtensions : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
    public var unhandledCriticalExtensions : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier> = (null : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>);
    public var extKeyUsage : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage> = (null : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>);
    public var unknownExtKeyUsage : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier> = (null : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>);
    public var basicConstraintsValid : Bool = false;
    public var isCA : Bool = false;
    public var maxPathLen : go.GoInt = 0;
    public var maxPathLenZero : Bool = false;
    public var subjectKeyId : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var authorityKeyId : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var oCSPServer : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var issuingCertificateURL : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var dNSNames : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var emailAddresses : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var iPAddresses : go.Slice<go._internal.net.Net_ip.IP> = (null : go.Slice<go._internal.net.Net_ip.IP>);
    public var uRIs : go.Slice<go.Ref<go._internal.net.url.Url_url.URL>> = (null : go.Slice<go.Ref<go._internal.net.url.Url_url.URL>>);
    public var permittedDNSDomainsCritical : Bool = false;
    public var permittedDNSDomains : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var excludedDNSDomains : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var permittedIPRanges : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>> = (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>);
    public var excludedIPRanges : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>> = (null : go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>);
    public var permittedEmailAddresses : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var excludedEmailAddresses : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var permittedURIDomains : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var excludedURIDomains : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var cRLDistributionPoints : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var policyIdentifiers : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier> = (null : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>);
    public function new(?raw:go.Slice<go.GoUInt8>, ?rawTBSCertificate:go.Slice<go.GoUInt8>, ?rawSubjectPublicKeyInfo:go.Slice<go.GoUInt8>, ?rawSubject:go.Slice<go.GoUInt8>, ?rawIssuer:go.Slice<go.GoUInt8>, ?signature:go.Slice<go.GoUInt8>, ?signatureAlgorithm:go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm, ?publicKeyAlgorithm:go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm, ?publicKey:go.AnyInterface, ?version:go.GoInt, ?serialNumber:go.Ref<go._internal.math.big.Big_int_.Int_>, ?issuer:go._internal.crypto.x509.pkix.Pkix_name.Name, ?subject:go._internal.crypto.x509.pkix.Pkix_name.Name, ?notBefore:go._internal.time.Time_time.Time, ?notAfter:go._internal.time.Time_time.Time, ?keyUsage:go._internal.crypto.x509.X509_keyusage.KeyUsage, ?extensions:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>, ?extraExtensions:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>, ?unhandledCriticalExtensions:go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>, ?extKeyUsage:go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>, ?unknownExtKeyUsage:go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>, ?basicConstraintsValid:Bool, ?isCA:Bool, ?maxPathLen:go.GoInt, ?maxPathLenZero:Bool, ?subjectKeyId:go.Slice<go.GoUInt8>, ?authorityKeyId:go.Slice<go.GoUInt8>, ?oCSPServer:go.Slice<go.GoString>, ?issuingCertificateURL:go.Slice<go.GoString>, ?dNSNames:go.Slice<go.GoString>, ?emailAddresses:go.Slice<go.GoString>, ?iPAddresses:go.Slice<go._internal.net.Net_ip.IP>, ?uRIs:go.Slice<go.Ref<go._internal.net.url.Url_url.URL>>, ?permittedDNSDomainsCritical:Bool, ?permittedDNSDomains:go.Slice<go.GoString>, ?excludedDNSDomains:go.Slice<go.GoString>, ?permittedIPRanges:go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>, ?excludedIPRanges:go.Slice<go.Ref<go._internal.net.Net_ipnet.IPNet>>, ?permittedEmailAddresses:go.Slice<go.GoString>, ?excludedEmailAddresses:go.Slice<go.GoString>, ?permittedURIDomains:go.Slice<go.GoString>, ?excludedURIDomains:go.Slice<go.GoString>, ?cRLDistributionPoints:go.Slice<go.GoString>, ?policyIdentifiers:go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>) {
        if (raw != null) this.raw = raw;
        if (rawTBSCertificate != null) this.rawTBSCertificate = rawTBSCertificate;
        if (rawSubjectPublicKeyInfo != null) this.rawSubjectPublicKeyInfo = rawSubjectPublicKeyInfo;
        if (rawSubject != null) this.rawSubject = rawSubject;
        if (rawIssuer != null) this.rawIssuer = rawIssuer;
        if (signature != null) this.signature = signature;
        if (signatureAlgorithm != null) this.signatureAlgorithm = signatureAlgorithm;
        if (publicKeyAlgorithm != null) this.publicKeyAlgorithm = publicKeyAlgorithm;
        if (publicKey != null) this.publicKey = publicKey;
        if (version != null) this.version = version;
        if (serialNumber != null) this.serialNumber = serialNumber;
        if (issuer != null) this.issuer = issuer;
        if (subject != null) this.subject = subject;
        if (notBefore != null) this.notBefore = notBefore;
        if (notAfter != null) this.notAfter = notAfter;
        if (keyUsage != null) this.keyUsage = keyUsage;
        if (extensions != null) this.extensions = extensions;
        if (extraExtensions != null) this.extraExtensions = extraExtensions;
        if (unhandledCriticalExtensions != null) this.unhandledCriticalExtensions = unhandledCriticalExtensions;
        if (extKeyUsage != null) this.extKeyUsage = extKeyUsage;
        if (unknownExtKeyUsage != null) this.unknownExtKeyUsage = unknownExtKeyUsage;
        if (basicConstraintsValid != null) this.basicConstraintsValid = basicConstraintsValid;
        if (isCA != null) this.isCA = isCA;
        if (maxPathLen != null) this.maxPathLen = maxPathLen;
        if (maxPathLenZero != null) this.maxPathLenZero = maxPathLenZero;
        if (subjectKeyId != null) this.subjectKeyId = subjectKeyId;
        if (authorityKeyId != null) this.authorityKeyId = authorityKeyId;
        if (oCSPServer != null) this.oCSPServer = oCSPServer;
        if (issuingCertificateURL != null) this.issuingCertificateURL = issuingCertificateURL;
        if (dNSNames != null) this.dNSNames = dNSNames;
        if (emailAddresses != null) this.emailAddresses = emailAddresses;
        if (iPAddresses != null) this.iPAddresses = iPAddresses;
        if (uRIs != null) this.uRIs = uRIs;
        if (permittedDNSDomainsCritical != null) this.permittedDNSDomainsCritical = permittedDNSDomainsCritical;
        if (permittedDNSDomains != null) this.permittedDNSDomains = permittedDNSDomains;
        if (excludedDNSDomains != null) this.excludedDNSDomains = excludedDNSDomains;
        if (permittedIPRanges != null) this.permittedIPRanges = permittedIPRanges;
        if (excludedIPRanges != null) this.excludedIPRanges = excludedIPRanges;
        if (permittedEmailAddresses != null) this.permittedEmailAddresses = permittedEmailAddresses;
        if (excludedEmailAddresses != null) this.excludedEmailAddresses = excludedEmailAddresses;
        if (permittedURIDomains != null) this.permittedURIDomains = permittedURIDomains;
        if (excludedURIDomains != null) this.excludedURIDomains = excludedURIDomains;
        if (cRLDistributionPoints != null) this.cRLDistributionPoints = cRLDistributionPoints;
        if (policyIdentifiers != null) this.policyIdentifiers = policyIdentifiers;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "raw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "rawTBSCertificate", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "rawSubjectPublicKeyInfo", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "rawSubject", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "rawIssuer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "signature", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "signatureAlgorithm", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_signaturealgorithmdotsignaturealgorithm.__type__godot_internaldotcryptodotx509dotX509_signaturealgorithmdotSignatureAlgorithm }, optional : false },
{ name : "publicKeyAlgorithm", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_publickeyalgorithmdotpublickeyalgorithm.__type__godot_internaldotcryptodotx509dotX509_publickeyalgorithmdotPublicKeyAlgorithm }, optional : false },
{ name : "publicKey", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false },
{ name : "version", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "serialNumber", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false },
{ name : "issuer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_namedotname.__type__godot_internaldotcryptodotx509dotpkixdotPkix_namedotName }, optional : false },
{ name : "subject", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_namedotname.__type__godot_internaldotcryptodotx509dotpkixdotPkix_namedotName }, optional : false },
{ name : "notBefore", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false },
{ name : "notAfter", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false },
{ name : "keyUsage", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_keyusagedotkeyusage.__type__godot_internaldotcryptodotx509dotX509_keyusagedotKeyUsage }, optional : false },
{ name : "extensions", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) }, optional : false },
{ name : "extraExtensions", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) }, optional : false },
{ name : "unhandledCriticalExtensions", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }) }, optional : false },
{ name : "extKeyUsage", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_extkeyusagedotextkeyusage.__type__godot_internaldotcryptodotx509dotX509_extkeyusagedotExtKeyUsage }) }, optional : false },
{ name : "unknownExtKeyUsage", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }) }, optional : false },
{ name : "basicConstraintsValid", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "isCA", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "maxPathLen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "maxPathLenZero", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "subjectKeyId", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "authorityKeyId", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "oCSPServer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "issuingCertificateURL", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "dNSNames", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "emailAddresses", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "iPAddresses", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipdotip.__type__godot_internaldotnetdotNet_ipdotIP }) }, optional : false },
{ name : "uRIs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL }) }) }, optional : false },
{ name : "permittedDNSDomainsCritical", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "permittedDNSDomains", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "excludedDNSDomains", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "permittedIPRanges", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipnetdotipnet.__type__godot_internaldotnetdotNet_ipnetdotIPNet }) }) }, optional : false },
{ name : "excludedIPRanges", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipnetdotipnet.__type__godot_internaldotnetdotNet_ipnetdotIPNet }) }) }, optional : false },
{ name : "permittedEmailAddresses", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "excludedEmailAddresses", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "permittedURIDomains", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "excludedURIDomains", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "cRLDistributionPoints", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "policyIdentifiers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }) }, optional : false }])));
    public function __copy__() {
        return new Certificate(
raw,
rawTBSCertificate,
rawSubjectPublicKeyInfo,
rawSubject,
rawIssuer,
signature,
signatureAlgorithm,
publicKeyAlgorithm,
publicKey,
version,
serialNumber,
issuer,
subject,
notBefore,
notAfter,
keyUsage,
extensions,
extraExtensions,
unhandledCriticalExtensions,
extKeyUsage,
unknownExtKeyUsage,
basicConstraintsValid,
isCA,
maxPathLen,
maxPathLenZero,
subjectKeyId,
authorityKeyId,
oCSPServer,
issuingCertificateURL,
dNSNames,
emailAddresses,
iPAddresses,
uRIs,
permittedDNSDomainsCritical,
permittedDNSDomains,
excludedDNSDomains,
permittedIPRanges,
excludedIPRanges,
permittedEmailAddresses,
excludedEmailAddresses,
permittedURIDomains,
excludedURIDomains,
cRLDistributionPoints,
policyIdentifiers);
    }
}
