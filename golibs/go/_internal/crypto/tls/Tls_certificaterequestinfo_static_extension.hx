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
@:keep @:allow(go._internal.crypto.tls.Tls.CertificateRequestInfo_asInterface) class CertificateRequestInfo_static_extension {
    @:keep
    @:tdfield
    static public function supportsCertificate( _cri:go.Ref<go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo>, _c:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>):go.Error {
        @:recv var _cri:go.Ref<go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo> = _cri;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1321"
        {
            var __tmp__ = go._internal.crypto.tls.Tls__selectsignaturescheme._selectSignatureScheme((@:checkr _cri ?? throw "null pointer dereference").version, _c, (@:checkr _cri ?? throw "null pointer dereference").signatureSchemes), __3:go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1322"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1325"
        if (((@:checkr _cri ?? throw "null pointer dereference").acceptableCAs.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1326"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1329"
        if ((@:checkr _c ?? throw "null pointer dereference").certificate != null) for (_j => _cert in (@:checkr _c ?? throw "null pointer dereference").certificate) {
            var _x509Cert = (@:checkr _c ?? throw "null pointer dereference").leaf;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1333"
            if (((_j != (0 : go.GoInt)) || ({
                final value = _x509Cert;
                (value == null || (value : Dynamic).__nil__);
            }) : Bool)) {
                var _err:go.Error = (null : go.Error);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1335"
                {
                    {
                        var __tmp__ = go._internal.crypto.x509.X509_parsecertificate.parseCertificate(_cert);
                        _x509Cert = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1336"
                        return go._internal.fmt.Fmt_errorf.errorf(("failed to parse certificate #%d in the chain: %w" : go.GoString), new go.AnyInterface(_j, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), ({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }));
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1340"
            if ((@:checkr _cri ?? throw "null pointer dereference").acceptableCAs != null) for (__4 => _ca in (@:checkr _cri ?? throw "null pointer dereference").acceptableCAs) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1341"
                if (go._internal.bytes.Bytes_equal.equal((@:checkr _x509Cert ?? throw "null pointer dereference").rawIssuer, _ca)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1342"
                    return (null : go.Error);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1346"
        return go._internal.errors.Errors_new_.new_(("chain is not signed by an acceptable CA" : go.GoString));
    }
    @:keep
    @:tdfield
    static public function context( _c:go.Ref<go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo>):go._internal.context.Context_context.Context {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L488"
        return (@:checkr _c ?? throw "null pointer dereference")._ctx;
    }
}
