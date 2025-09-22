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
class Certificate_asInterface {
    @:keep
    public dynamic function createCRL(_rand:go._internal.io.Io_reader.Reader, _priv:go.AnyInterface, _revokedCerts:go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>, _now:go._internal.time.Time_time.Time, _expiry:go._internal.time.Time_time.Time):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.createCRL(_rand, _priv, _revokedCerts, _now, _expiry);
    @:keep
    public dynamic function checkCRLSignature(_crl:go.Ref<go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList>):go.Error return @:_0 __self__.value.checkCRLSignature(_crl);
    @:keep
    public dynamic function _getSANExtension():go.Slice<go.GoUInt8> return @:_0 __self__.value._getSANExtension();
    @:keep
    public dynamic function _hasNameConstraints():Bool return @:_0 __self__.value._hasNameConstraints();
    @:keep
    public dynamic function checkSignature(_algo:go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm, _signed:go.Slice<go.GoUInt8>, _signature:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.checkSignature(_algo, _signed, _signature);
    @:keep
    public dynamic function checkSignatureFrom(_parent:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):go.Error return @:_0 __self__.value.checkSignatureFrom(_parent);
    @:keep
    public dynamic function _hasSANExtension():Bool return @:_0 __self__.value._hasSANExtension();
    @:keep
    public dynamic function equal(_other:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):Bool return @:_0 __self__.value.equal(_other);
    @:keep
    public dynamic function verifyHostname(_h:go.GoString):go.Error return @:_0 __self__.value.verifyHostname(_h);
    @:keep
    public dynamic function _buildChains(_currentChain:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>, _sigChecks:go.Pointer<go.GoInt>, _opts:go.Ref<go._internal.crypto.x509.X509_verifyoptions.VerifyOptions>):{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } return @:_0 __self__.value._buildChains(_currentChain, _sigChecks, _opts);
    @:keep
    public dynamic function verify(_opts:go._internal.crypto.x509.X509_verifyoptions.VerifyOptions):{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } return @:_0 __self__.value.verify(_opts);
    @:keep
    public dynamic function _isValid(_certType:go.GoInt, _currentChain:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>, _opts:go.Ref<go._internal.crypto.x509.X509_verifyoptions.VerifyOptions>):go.Error return @:_0 __self__.value._isValid(_certType, _currentChain, _opts);
    @:keep
    public dynamic function _checkNameConstraints(_count:go.Pointer<go.GoInt>, _maxConstraintComparisons:go.GoInt, _nameType:go.GoString, _name:go.GoString, _parsedName:go.AnyInterface, _match:(go.AnyInterface, go.AnyInterface) -> { var _0 : Bool; var _1 : go.Error; }, _permitted:go.AnyInterface, _excluded:go.AnyInterface):go.Error return @:_0 __self__.value._checkNameConstraints(_count, _maxConstraintComparisons, _nameType, _name, _parsedName, _match, _permitted, _excluded);
    @:keep
    public dynamic function _systemVerify(_opts:go.Ref<go._internal.crypto.x509.X509_verifyoptions.VerifyOptions>):{ var _0 : go.Slice<go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>>; var _1 : go.Error; } return @:_0 __self__.value._systemVerify(_opts);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.x509.X509_certificatepointer.CertificatePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
