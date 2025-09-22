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
@:structInit @:using(go._internal.crypto.x509.X509_certificateinvaliderror_static_extension.CertificateInvalidError_static_extension) @:using(go._internal.crypto.x509.X509_certificateinvaliderror_static_extension.CertificateInvalidError_static_extension) class CertificateInvalidError {
    public var cert : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = (null : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>);
    public var reason : go._internal.crypto.x509.X509_invalidreason.InvalidReason = ((0 : go.GoInt) : go._internal.crypto.x509.X509_invalidreason.InvalidReason);
    public var detail : go.GoString = "";
    public function new(?cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, ?reason:go._internal.crypto.x509.X509_invalidreason.InvalidReason, ?detail:go.GoString) {
        if (cert != null) this.cert = cert;
        if (reason != null) this.reason = reason;
        if (detail != null) this.detail = detail;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "cert", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificatedotcertificate.__type__godot_internaldotcryptodotx509dotX509_certificatedotCertificate }) }, optional : false }, { name : "reason", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_invalidreasondotinvalidreason.__type__godot_internaldotcryptodotx509dotX509_invalidreasondotInvalidReason }, optional : false }, { name : "detail", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new CertificateInvalidError(cert, reason, detail);
    }
}
