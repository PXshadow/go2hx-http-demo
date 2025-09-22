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
@:structInit @:using(go._internal.crypto.tls.Tls_t_ecdhekeyagreement_static_extension.T_ecdheKeyAgreement_static_extension) @:using(go._internal.crypto.tls.Tls_t_ecdhekeyagreement_static_extension.T_ecdheKeyAgreement_static_extension) class T_ecdheKeyAgreement {
    public var _version : go.GoUInt16 = 0;
    public var _isRSA : Bool = false;
    public var _key : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = (null : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>);
    public var _ckx : go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg> = (null : go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>);
    public var _preMasterSecret : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_version:go.GoUInt16, ?_isRSA:Bool, ?_key:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>, ?_ckx:go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>, ?_preMasterSecret:go.Slice<go.GoUInt8>) {
        if (_version != null) this._version = _version;
        if (_isRSA != null) this._isRSA = _isRSA;
        if (_key != null) this._key = _key;
        if (_ckx != null) this._ckx = _ckx;
        if (_preMasterSecret != null) this._preMasterSecret = _preMasterSecret;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_version", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "_isRSA", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_key", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdhdotEcdh_privatekeydotPrivateKey }) }, optional : false }, { name : "_ckx", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clientkeyexchangemsgdott_clientkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_clientkeyexchangemsgdotT_clientKeyExchangeMsg }) }, optional : false }, { name : "_preMasterSecret", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_ecdheKeyAgreement(_version, _isRSA, _key, _ckx, _preMasterSecret);
    }
}
