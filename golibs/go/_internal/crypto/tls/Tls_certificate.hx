package go._internal.crypto.tls;
import go._internal.internal.cpu.Cpu;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.fmt.Fmt;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.crypto.rsa.Rsa;
import go._internal.io.Io;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.rc4.Rc4;
import go._internal.crypto.des.Des;
import go._internal.crypto.cipher.Cipher;
import go._internal.crypto.aes.Aes;
import go._internal.crypto.sha1.Sha1;
import go._internal.crypto.hmac.Hmac;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.internal.boring.Boring;
import _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305;
import go._internal.container.list.List;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.bytes.Bytes;
import go._internal.crypto.md5.Md5;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.crypto.sha512.Sha512;
import go._internal.context.Context;
import go._internal.os.Os;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.x509.X509;
import go._internal.runtime.Runtime;
import _internal.golangdotorg.x.crypto.hkdf.Hkdf;
import go._internal.crypto.rand.Rand;
import go._internal.time.Time;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte;
@:structInit @:using(go._internal.crypto.tls.Tls_certificate_static_extension.Certificate_static_extension) @:using(go._internal.crypto.tls.Tls_certificate_static_extension.Certificate_static_extension) class Certificate {
    public var certificate : go.Slice<go.Slice<go.GoUInt8>> = (null : go.Slice<go.Slice<go.GoUInt8>>);
    public var privateKey : go._internal.crypto.Crypto_privatekey.PrivateKey = (null : go._internal.crypto.Crypto_privatekey.PrivateKey);
    public var supportedSignatureAlgorithms : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme> = (null : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
    public var oCSPStaple : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var signedCertificateTimestamps : go.Slice<go.Slice<go.GoUInt8>> = (null : go.Slice<go.Slice<go.GoUInt8>>);
    public var leaf : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = (null : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>);
    public function new(?certificate:go.Slice<go.Slice<go.GoUInt8>>, ?privateKey:go._internal.crypto.Crypto_privatekey.PrivateKey, ?supportedSignatureAlgorithms:go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>, ?oCSPStaple:go.Slice<go.GoUInt8>, ?signedCertificateTimestamps:go.Slice<go.Slice<go.GoUInt8>>, ?leaf:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>) {
        if (certificate != null) this.certificate = certificate;
        if (privateKey != null) this.privateKey = privateKey;
        if (supportedSignatureAlgorithms != null) this.supportedSignatureAlgorithms = supportedSignatureAlgorithms;
        if (oCSPStaple != null) this.oCSPStaple = oCSPStaple;
        if (signedCertificateTimestamps != null) this.signedCertificateTimestamps = signedCertificateTimestamps;
        if (leaf != null) this.leaf = leaf;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "certificate", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }) }, optional : false }, { name : "privateKey", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_privatekeydotprivatekey.__type__godot_internaldotcryptodotCrypto_privatekeydotPrivateKey }, optional : false }, { name : "supportedSignatureAlgorithms", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_signatureschemedotsignaturescheme.__type__godot_internaldotcryptodottlsdotTls_signatureschemedotSignatureScheme }) }, optional : false }, { name : "oCSPStaple", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "signedCertificateTimestamps", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }) }, optional : false }, { name : "leaf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificatedotcertificate.__type__godot_internaldotcryptodotx509dotX509_certificatedotCertificate }) }, optional : false }])));
    public function __copy__() {
        return new Certificate(certificate, privateKey, supportedSignatureAlgorithms, oCSPStaple, signedCertificateTimestamps, leaf);
    }
}
