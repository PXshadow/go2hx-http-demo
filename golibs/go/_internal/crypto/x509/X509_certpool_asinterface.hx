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
class CertPool_asInterface {
    @:keep
    public dynamic function equal(_other:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>):Bool return @:_0 __self__.value.equal(_other);
    @:keep
    public dynamic function subjects():go.Slice<go.Slice<go.GoUInt8>> return @:_0 __self__.value.subjects();
    @:keep
    public dynamic function appendCertsFromPEM(_pemCerts:go.Slice<go.GoUInt8>):Bool return @:_0 __self__.value.appendCertsFromPEM(_pemCerts);
    @:keep
    public dynamic function _addCertFunc(_rawSum224:go._internal.crypto.x509.X509_t_sum224.T_sum224, _rawSubject:go.GoString, _getCert:() -> { var _0 : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>; var _1 : go.Error; }):Void @:_0 __self__.value._addCertFunc(_rawSum224, _rawSubject, _getCert);
    @:keep
    public dynamic function addCert(_cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):Void @:_0 __self__.value.addCert(_cert);
    @:keep
    public dynamic function _contains(_cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):Bool return @:_0 __self__.value._contains(_cert);
    @:keep
    public dynamic function _findPotentialParents(_cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>> return @:_0 __self__.value._findPotentialParents(_cert);
    @:keep
    public dynamic function clone():go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> return @:_0 __self__.value.clone();
    @:keep
    public dynamic function _cert(_n:go.GoInt):{ var _0 : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>; var _1 : go.Error; } return @:_0 __self__.value._cert(_n);
    @:keep
    public dynamic function _len():go.GoInt return @:_0 __self__.value._len();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.x509.X509_certpoolpointer.CertPoolPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
