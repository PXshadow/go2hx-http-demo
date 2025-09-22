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
@:structInit @:using(go._internal.crypto.x509.X509_t_rfc1423algo_static_extension.T_rfc1423Algo_static_extension) @:using(go._internal.crypto.x509.X509_t_rfc1423algo_static_extension.T_rfc1423Algo_static_extension) class T_rfc1423Algo {
    public var _cipher : go._internal.crypto.x509.X509_pemcipher.PEMCipher = ((0 : go.GoInt) : go._internal.crypto.x509.X509_pemcipher.PEMCipher);
    public var _name : go.GoString = "";
    public var _cipherFunc : go.Slice<go.GoUInt8> -> { var _0 : go._internal.crypto.cipher.Cipher_block.Block; var _1 : go.Error; } = null;
    public var _keySize : go.GoInt = 0;
    public var _blockSize : go.GoInt = 0;
    public function new(?_cipher:go._internal.crypto.x509.X509_pemcipher.PEMCipher, ?_name:go.GoString, ?_cipherFunc:go.Slice<go.GoUInt8> -> { var _0 : go._internal.crypto.cipher.Cipher_block.Block; var _1 : go.Error; }, ?_keySize:go.GoInt, ?_blockSize:go.GoInt) {
        if (_cipher != null) this._cipher = _cipher;
        if (_name != null) this._name = _name;
        if (_cipherFunc != null) this._cipherFunc = _cipherFunc;
        if (_keySize != null) this._keySize = _keySize;
        if (_blockSize != null) this._blockSize = _blockSize;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_cipher", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_pemcipherdotpemcipher.__type__godot_internaldotcryptodotx509dotX509_pemcipherdotPEMCipher }, optional : false }, { name : "_name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_cipherFunc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_blockdotblock.__type__godot_internaldotcryptodotcipherdotCipher_blockdotBlock, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "_keySize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_blockSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_rfc1423Algo(_cipher, _name, _cipherFunc, _keySize, _blockSize);
    }
}
