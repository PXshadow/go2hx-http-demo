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
function cipherSuites():go.Slice<go.Ref<go._internal.crypto.tls.Tls_ciphersuite.CipherSuite>> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L54"
        return (new go.Slice<go.Ref<go._internal.crypto.tls.Tls_ciphersuite.CipherSuite>>(17, 17, ...[
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((47 : go.GoUInt16), ("TLS_RSA_WITH_AES_128_CBC_SHA" : go.GoString), go._internal.crypto.tls.Tls__supporteduptotls12._supportedUpToTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((53 : go.GoUInt16), ("TLS_RSA_WITH_AES_256_CBC_SHA" : go.GoString), go._internal.crypto.tls.Tls__supporteduptotls12._supportedUpToTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((156 : go.GoUInt16), ("TLS_RSA_WITH_AES_128_GCM_SHA256" : go.GoString), go._internal.crypto.tls.Tls__supportedonlytls12._supportedOnlyTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((157 : go.GoUInt16), ("TLS_RSA_WITH_AES_256_GCM_SHA384" : go.GoString), go._internal.crypto.tls.Tls__supportedonlytls12._supportedOnlyTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((4865 : go.GoUInt16), ("TLS_AES_128_GCM_SHA256" : go.GoString), go._internal.crypto.tls.Tls__supportedonlytls13._supportedOnlyTLS13, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((4866 : go.GoUInt16), ("TLS_AES_256_GCM_SHA384" : go.GoString), go._internal.crypto.tls.Tls__supportedonlytls13._supportedOnlyTLS13, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((4867 : go.GoUInt16), ("TLS_CHACHA20_POLY1305_SHA256" : go.GoString), go._internal.crypto.tls.Tls__supportedonlytls13._supportedOnlyTLS13, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((49161 : go.GoUInt16), ("TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA" : go.GoString), go._internal.crypto.tls.Tls__supporteduptotls12._supportedUpToTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((49162 : go.GoUInt16), ("TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA" : go.GoString), go._internal.crypto.tls.Tls__supporteduptotls12._supportedUpToTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((49171 : go.GoUInt16), ("TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA" : go.GoString), go._internal.crypto.tls.Tls__supporteduptotls12._supportedUpToTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((49172 : go.GoUInt16), ("TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA" : go.GoString), go._internal.crypto.tls.Tls__supporteduptotls12._supportedUpToTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((49195 : go.GoUInt16), ("TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256" : go.GoString), go._internal.crypto.tls.Tls__supportedonlytls12._supportedOnlyTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((49196 : go.GoUInt16), ("TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384" : go.GoString), go._internal.crypto.tls.Tls__supportedonlytls12._supportedOnlyTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((49199 : go.GoUInt16), ("TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256" : go.GoString), go._internal.crypto.tls.Tls__supportedonlytls12._supportedOnlyTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((49200 : go.GoUInt16), ("TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384" : go.GoString), go._internal.crypto.tls.Tls__supportedonlytls12._supportedOnlyTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((52392 : go.GoUInt16), ("TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256" : go.GoString), go._internal.crypto.tls.Tls__supportedonlytls12._supportedOnlyTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite),
(new go._internal.crypto.tls.Tls_ciphersuite.CipherSuite((52393 : go.GoUInt16), ("TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256" : go.GoString), go._internal.crypto.tls.Tls__supportedonlytls12._supportedOnlyTLS12, false) : go._internal.crypto.tls.Tls_ciphersuite.CipherSuite)]) : go.Slice<go.Ref<go._internal.crypto.tls.Tls_ciphersuite.CipherSuite>>);
    }
