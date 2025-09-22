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
@:structInit @:using(go._internal.crypto.x509.X509_t_lazycert_static_extension.T_lazyCert_static_extension) @:using(go._internal.crypto.x509.X509_t_lazycert_static_extension.T_lazyCert_static_extension) class T_lazyCert {
    public var _rawSubject : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _getCert : () -> { var _0 : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>; var _1 : go.Error; } = null;
    public function new(?_rawSubject:go.Slice<go.GoUInt8>, ?_getCert:() -> { var _0 : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>; var _1 : go.Error; }) {
        if (_rawSubject != null) this._rawSubject = _rawSubject;
        if (_getCert != null) this._getCert = _getCert;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_rawSubject", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_getCert", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificatedotcertificate.__type__godot_internaldotcryptodotx509dotX509_certificatedotCertificate }), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new T_lazyCert(_rawSubject, _getCert);
    }
}
