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
@:structInit @:using(go._internal.crypto.tls.Tls_t_certificaterequestmsg_static_extension.T_certificateRequestMsg_static_extension) @:using(go._internal.crypto.tls.Tls_t_certificaterequestmsg_static_extension.T_certificateRequestMsg_static_extension) class T_certificateRequestMsg {
    public var _raw : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _hasSignatureAlgorithm : Bool = false;
    public var _certificateTypes : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _supportedSignatureAlgorithms : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme> = (null : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
    public var _certificateAuthorities : go.Slice<go.Slice<go.GoUInt8>> = (null : go.Slice<go.Slice<go.GoUInt8>>);
    public function new(?_raw:go.Slice<go.GoUInt8>, ?_hasSignatureAlgorithm:Bool, ?_certificateTypes:go.Slice<go.GoUInt8>, ?_supportedSignatureAlgorithms:go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>, ?_certificateAuthorities:go.Slice<go.Slice<go.GoUInt8>>) {
        if (_raw != null) this._raw = _raw;
        if (_hasSignatureAlgorithm != null) this._hasSignatureAlgorithm = _hasSignatureAlgorithm;
        if (_certificateTypes != null) this._certificateTypes = _certificateTypes;
        if (_supportedSignatureAlgorithms != null) this._supportedSignatureAlgorithms = _supportedSignatureAlgorithms;
        if (_certificateAuthorities != null) this._certificateAuthorities = _certificateAuthorities;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_raw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_hasSignatureAlgorithm", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_certificateTypes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_supportedSignatureAlgorithms", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_signatureschemedotsignaturescheme.__type__godot_internaldotcryptodottlsdotTls_signatureschemedotSignatureScheme }) }, optional : false }, { name : "_certificateAuthorities", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }) }, optional : false }])));
    public function __copy__() {
        return new T_certificateRequestMsg(_raw, _hasSignatureAlgorithm, _certificateTypes, _supportedSignatureAlgorithms, _certificateAuthorities);
    }
}
