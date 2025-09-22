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
@:structInit @:using(go._internal.crypto.tls.Tls_connectionstate_static_extension.ConnectionState_static_extension) @:using(go._internal.crypto.tls.Tls_connectionstate_static_extension.ConnectionState_static_extension) class ConnectionState {
    public var version : go.GoUInt16 = 0;
    public var handshakeComplete : Bool = false;
    public var didResume : Bool = false;
    public var cipherSuite : go.GoUInt16 = 0;
    public var negotiatedProtocol : go.GoString = "";
    public var negotiatedProtocolIsMutual : Bool = false;
    public var serverName : go.GoString = "";
    public var peerCertificates : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>> = (null : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
    public var verifiedChains : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>> = (null : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>);
    public var signedCertificateTimestamps : go.Slice<go.Slice<go.GoUInt8>> = (null : go.Slice<go.Slice<go.GoUInt8>>);
    public var oCSPResponse : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var tLSUnique : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _ekm : (go.GoString, go.Slice<go.GoUInt8>, go.GoInt) -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = null;
    public function new(?version:go.GoUInt16, ?handshakeComplete:Bool, ?didResume:Bool, ?cipherSuite:go.GoUInt16, ?negotiatedProtocol:go.GoString, ?negotiatedProtocolIsMutual:Bool, ?serverName:go.GoString, ?peerCertificates:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>, ?verifiedChains:go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>, ?signedCertificateTimestamps:go.Slice<go.Slice<go.GoUInt8>>, ?oCSPResponse:go.Slice<go.GoUInt8>, ?tLSUnique:go.Slice<go.GoUInt8>, ?_ekm:(go.GoString, go.Slice<go.GoUInt8>, go.GoInt) -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; }) {
        if (version != null) this.version = version;
        if (handshakeComplete != null) this.handshakeComplete = handshakeComplete;
        if (didResume != null) this.didResume = didResume;
        if (cipherSuite != null) this.cipherSuite = cipherSuite;
        if (negotiatedProtocol != null) this.negotiatedProtocol = negotiatedProtocol;
        if (negotiatedProtocolIsMutual != null) this.negotiatedProtocolIsMutual = negotiatedProtocolIsMutual;
        if (serverName != null) this.serverName = serverName;
        if (peerCertificates != null) this.peerCertificates = peerCertificates;
        if (verifiedChains != null) this.verifiedChains = verifiedChains;
        if (signedCertificateTimestamps != null) this.signedCertificateTimestamps = signedCertificateTimestamps;
        if (oCSPResponse != null) this.oCSPResponse = oCSPResponse;
        if (tLSUnique != null) this.tLSUnique = tLSUnique;
        if (_ekm != null) this._ekm = _ekm;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "version", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "handshakeComplete", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "didResume", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "cipherSuite", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "negotiatedProtocol", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "negotiatedProtocolIsMutual", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "serverName", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "peerCertificates", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificatedotcertificate.__type__godot_internaldotcryptodotx509dotX509_certificatedotCertificate }) }) }, optional : false },
{ name : "verifiedChains", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificatedotcertificate.__type__godot_internaldotcryptodotx509dotX509_certificatedotCertificate }) }) }) }, optional : false },
{ name : "signedCertificateTimestamps", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }) }, optional : false },
{ name : "oCSPResponse", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "tLSUnique", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_ekm", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }), go._internal.internal.reflect.GoType.basic(int_kind)] }, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new ConnectionState(
version,
handshakeComplete,
didResume,
cipherSuite,
negotiatedProtocol,
negotiatedProtocolIsMutual,
serverName,
peerCertificates,
verifiedChains,
signedCertificateTimestamps,
oCSPResponse,
tLSUnique,
_ekm);
    }
}
