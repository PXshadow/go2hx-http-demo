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
@:structInit @:using(go._internal.crypto.x509.X509_certpool_static_extension.CertPool_static_extension) @:using(go._internal.crypto.x509.X509_certpool_static_extension.CertPool_static_extension) class CertPool {
    public var _byName : go.GoMap<go.GoString, go.Slice<go.GoInt>> = (null : go.GoMap<go.GoString, go.Slice<go.GoInt>>);
    public var _lazyCerts : go.Slice<go._internal.crypto.x509.X509_t_lazycert.T_lazyCert> = (null : go.Slice<go._internal.crypto.x509.X509_t_lazycert.T_lazyCert>);
    public var _haveSum : go.GoMap<go._internal.crypto.x509.X509_t_sum224.T_sum224, Bool> = (null : go.GoMap<go._internal.crypto.x509.X509_t_sum224.T_sum224, Bool>);
    public var _systemPool : Bool = false;
    public function new(?_byName:go.GoMap<go.GoString, go.Slice<go.GoInt>>, ?_lazyCerts:go.Slice<go._internal.crypto.x509.X509_t_lazycert.T_lazyCert>, ?_haveSum:go.GoMap<go._internal.crypto.x509.X509_t_sum224.T_sum224, Bool>, ?_systemPool:Bool) {
        if (_byName != null) this._byName = _byName;
        if (_lazyCerts != null) this._lazyCerts = _lazyCerts;
        if (_haveSum != null) this._haveSum = _haveSum;
        if (_systemPool != null) this._systemPool = _systemPool;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_byName", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }) }, optional : false }, { name : "_lazyCerts", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_lazycertdott_lazycert.__type__godot_internaldotcryptodotx509dotX509_t_lazycertdotT_lazyCert }) }, optional : false }, { name : "_haveSum", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_sum224dott_sum224.__type__godot_internaldotcryptodotx509dotX509_t_sum224dotT_sum224 }, { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }) }, optional : false }, { name : "_systemPool", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new CertPool(_byName, _lazyCerts, _haveSum, _systemPool);
    }
}
