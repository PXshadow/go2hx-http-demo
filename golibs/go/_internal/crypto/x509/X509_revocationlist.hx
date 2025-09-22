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
@:structInit @:using(go._internal.crypto.x509.X509_revocationlist_static_extension.RevocationList_static_extension) @:using(go._internal.crypto.x509.X509_revocationlist_static_extension.RevocationList_static_extension) class RevocationList {
    public var raw : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var rawTBSRevocationList : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var rawIssuer : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var issuer : go._internal.crypto.x509.pkix.Pkix_name.Name = ({} : go._internal.crypto.x509.pkix.Pkix_name.Name);
    public var authorityKeyId : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var signature : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var signatureAlgorithm : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm = ((0 : go.GoInt) : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm);
    public var revokedCertificateEntries : go.Slice<go._internal.crypto.x509.X509_revocationlistentry.RevocationListEntry> = (null : go.Slice<go._internal.crypto.x509.X509_revocationlistentry.RevocationListEntry>);
    public var revokedCertificates : go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>);
    public var number : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var thisUpdate : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var nextUpdate : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var extensions : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
    public var extraExtensions : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
    public function new(?raw:go.Slice<go.GoUInt8>, ?rawTBSRevocationList:go.Slice<go.GoUInt8>, ?rawIssuer:go.Slice<go.GoUInt8>, ?issuer:go._internal.crypto.x509.pkix.Pkix_name.Name, ?authorityKeyId:go.Slice<go.GoUInt8>, ?signature:go.Slice<go.GoUInt8>, ?signatureAlgorithm:go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm, ?revokedCertificateEntries:go.Slice<go._internal.crypto.x509.X509_revocationlistentry.RevocationListEntry>, ?revokedCertificates:go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>, ?number:go.Ref<go._internal.math.big.Big_int_.Int_>, ?thisUpdate:go._internal.time.Time_time.Time, ?nextUpdate:go._internal.time.Time_time.Time, ?extensions:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>, ?extraExtensions:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>) {
        if (raw != null) this.raw = raw;
        if (rawTBSRevocationList != null) this.rawTBSRevocationList = rawTBSRevocationList;
        if (rawIssuer != null) this.rawIssuer = rawIssuer;
        if (issuer != null) this.issuer = issuer;
        if (authorityKeyId != null) this.authorityKeyId = authorityKeyId;
        if (signature != null) this.signature = signature;
        if (signatureAlgorithm != null) this.signatureAlgorithm = signatureAlgorithm;
        if (revokedCertificateEntries != null) this.revokedCertificateEntries = revokedCertificateEntries;
        if (revokedCertificates != null) this.revokedCertificates = revokedCertificates;
        if (number != null) this.number = number;
        if (thisUpdate != null) this.thisUpdate = thisUpdate;
        if (nextUpdate != null) this.nextUpdate = nextUpdate;
        if (extensions != null) this.extensions = extensions;
        if (extraExtensions != null) this.extraExtensions = extraExtensions;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "raw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "rawTBSRevocationList", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "rawIssuer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "issuer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_namedotname.__type__godot_internaldotcryptodotx509dotpkixdotPkix_namedotName }, optional : false },
{ name : "authorityKeyId", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "signature", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "signatureAlgorithm", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_signaturealgorithmdotsignaturealgorithm.__type__godot_internaldotcryptodotx509dotX509_signaturealgorithmdotSignatureAlgorithm }, optional : false },
{ name : "revokedCertificateEntries", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_revocationlistentrydotrevocationlistentry.__type__godot_internaldotcryptodotx509dotX509_revocationlistentrydotRevocationListEntry }) }, optional : false },
{ name : "revokedCertificates", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_revokedcertificatedotrevokedcertificate.__type__godot_internaldotcryptodotx509dotpkixdotPkix_revokedcertificatedotRevokedCertificate }) }, optional : false },
{ name : "number", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false },
{ name : "thisUpdate", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false },
{ name : "nextUpdate", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false },
{ name : "extensions", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) }, optional : false },
{ name : "extraExtensions", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) }, optional : false }])));
    public function __copy__() {
        return new RevocationList(
raw,
rawTBSRevocationList,
rawIssuer,
issuer,
authorityKeyId,
signature,
signatureAlgorithm,
revokedCertificateEntries,
revokedCertificates,
number,
thisUpdate,
nextUpdate,
extensions,
extraExtensions);
    }
}
