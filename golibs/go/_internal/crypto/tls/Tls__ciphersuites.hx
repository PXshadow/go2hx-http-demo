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
var _cipherSuites : go.Slice<go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite>> = (new go.Slice<go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite>>(22, 22, ...[
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((52392 : go.GoUInt16), (32 : go.GoInt), (0 : go.GoInt), (12 : go.GoInt), go._internal.crypto.tls.Tls__ecdhersaka._ecdheRSAKA, (5 : go.GoInt), null, null, go._internal.crypto.tls.Tls__aeadchacha20poly1305._aeadChaCha20Poly1305) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((52393 : go.GoUInt16), (32 : go.GoInt), (0 : go.GoInt), (12 : go.GoInt), go._internal.crypto.tls.Tls__ecdheecdsaka._ecdheECDSAKA, (7 : go.GoInt), null, null, go._internal.crypto.tls.Tls__aeadchacha20poly1305._aeadChaCha20Poly1305) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49199 : go.GoUInt16), (16 : go.GoInt), (0 : go.GoInt), (4 : go.GoInt), go._internal.crypto.tls.Tls__ecdhersaka._ecdheRSAKA, (5 : go.GoInt), null, null, go._internal.crypto.tls.Tls__aeadaesgcm._aeadAESGCM) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49195 : go.GoUInt16), (16 : go.GoInt), (0 : go.GoInt), (4 : go.GoInt), go._internal.crypto.tls.Tls__ecdheecdsaka._ecdheECDSAKA, (7 : go.GoInt), null, null, go._internal.crypto.tls.Tls__aeadaesgcm._aeadAESGCM) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49200 : go.GoUInt16), (32 : go.GoInt), (0 : go.GoInt), (4 : go.GoInt), go._internal.crypto.tls.Tls__ecdhersaka._ecdheRSAKA, (13 : go.GoInt), null, null, go._internal.crypto.tls.Tls__aeadaesgcm._aeadAESGCM) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49196 : go.GoUInt16), (32 : go.GoInt), (0 : go.GoInt), (4 : go.GoInt), go._internal.crypto.tls.Tls__ecdheecdsaka._ecdheECDSAKA, (15 : go.GoInt), null, null, go._internal.crypto.tls.Tls__aeadaesgcm._aeadAESGCM) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49191 : go.GoUInt16), (16 : go.GoInt), (32 : go.GoInt), (16 : go.GoInt), go._internal.crypto.tls.Tls__ecdhersaka._ecdheRSAKA, (5 : go.GoInt), go._internal.crypto.tls.Tls__cipheraes._cipherAES, go._internal.crypto.tls.Tls__macsha256._macSHA256, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49171 : go.GoUInt16), (16 : go.GoInt), (20 : go.GoInt), (16 : go.GoInt), go._internal.crypto.tls.Tls__ecdhersaka._ecdheRSAKA, (1 : go.GoInt), go._internal.crypto.tls.Tls__cipheraes._cipherAES, go._internal.crypto.tls.Tls__macsha1._macSHA1, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49187 : go.GoUInt16), (16 : go.GoInt), (32 : go.GoInt), (16 : go.GoInt), go._internal.crypto.tls.Tls__ecdheecdsaka._ecdheECDSAKA, (7 : go.GoInt), go._internal.crypto.tls.Tls__cipheraes._cipherAES, go._internal.crypto.tls.Tls__macsha256._macSHA256, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49161 : go.GoUInt16), (16 : go.GoInt), (20 : go.GoInt), (16 : go.GoInt), go._internal.crypto.tls.Tls__ecdheecdsaka._ecdheECDSAKA, (3 : go.GoInt), go._internal.crypto.tls.Tls__cipheraes._cipherAES, go._internal.crypto.tls.Tls__macsha1._macSHA1, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49172 : go.GoUInt16), (32 : go.GoInt), (20 : go.GoInt), (16 : go.GoInt), go._internal.crypto.tls.Tls__ecdhersaka._ecdheRSAKA, (1 : go.GoInt), go._internal.crypto.tls.Tls__cipheraes._cipherAES, go._internal.crypto.tls.Tls__macsha1._macSHA1, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49162 : go.GoUInt16), (32 : go.GoInt), (20 : go.GoInt), (16 : go.GoInt), go._internal.crypto.tls.Tls__ecdheecdsaka._ecdheECDSAKA, (3 : go.GoInt), go._internal.crypto.tls.Tls__cipheraes._cipherAES, go._internal.crypto.tls.Tls__macsha1._macSHA1, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((156 : go.GoUInt16), (16 : go.GoInt), (0 : go.GoInt), (4 : go.GoInt), go._internal.crypto.tls.Tls__rsaka._rsaKA, (4 : go.GoInt), null, null, go._internal.crypto.tls.Tls__aeadaesgcm._aeadAESGCM) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((157 : go.GoUInt16), (32 : go.GoInt), (0 : go.GoInt), (4 : go.GoInt), go._internal.crypto.tls.Tls__rsaka._rsaKA, (12 : go.GoInt), null, null, go._internal.crypto.tls.Tls__aeadaesgcm._aeadAESGCM) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((60 : go.GoUInt16), (16 : go.GoInt), (32 : go.GoInt), (16 : go.GoInt), go._internal.crypto.tls.Tls__rsaka._rsaKA, (4 : go.GoInt), go._internal.crypto.tls.Tls__cipheraes._cipherAES, go._internal.crypto.tls.Tls__macsha256._macSHA256, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((47 : go.GoUInt16), (16 : go.GoInt), (20 : go.GoInt), (16 : go.GoInt), go._internal.crypto.tls.Tls__rsaka._rsaKA, (0 : go.GoInt), go._internal.crypto.tls.Tls__cipheraes._cipherAES, go._internal.crypto.tls.Tls__macsha1._macSHA1, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((53 : go.GoUInt16), (32 : go.GoInt), (20 : go.GoInt), (16 : go.GoInt), go._internal.crypto.tls.Tls__rsaka._rsaKA, (0 : go.GoInt), go._internal.crypto.tls.Tls__cipheraes._cipherAES, go._internal.crypto.tls.Tls__macsha1._macSHA1, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49170 : go.GoUInt16), (24 : go.GoInt), (20 : go.GoInt), (8 : go.GoInt), go._internal.crypto.tls.Tls__ecdhersaka._ecdheRSAKA, (1 : go.GoInt), go._internal.crypto.tls.Tls__cipher3des._cipher3DES, go._internal.crypto.tls.Tls__macsha1._macSHA1, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((10 : go.GoUInt16), (24 : go.GoInt), (20 : go.GoInt), (8 : go.GoInt), go._internal.crypto.tls.Tls__rsaka._rsaKA, (0 : go.GoInt), go._internal.crypto.tls.Tls__cipher3des._cipher3DES, go._internal.crypto.tls.Tls__macsha1._macSHA1, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((5 : go.GoUInt16), (16 : go.GoInt), (20 : go.GoInt), (0 : go.GoInt), go._internal.crypto.tls.Tls__rsaka._rsaKA, (0 : go.GoInt), go._internal.crypto.tls.Tls__cipherrc4._cipherRC4, go._internal.crypto.tls.Tls__macsha1._macSHA1, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49169 : go.GoUInt16), (16 : go.GoInt), (20 : go.GoInt), (0 : go.GoInt), go._internal.crypto.tls.Tls__ecdhersaka._ecdheRSAKA, (1 : go.GoInt), go._internal.crypto.tls.Tls__cipherrc4._cipherRC4, go._internal.crypto.tls.Tls__macsha1._macSHA1, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite),
(new go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite((49159 : go.GoUInt16), (16 : go.GoInt), (20 : go.GoInt), (0 : go.GoInt), go._internal.crypto.tls.Tls__ecdheecdsaka._ecdheECDSAKA, (3 : go.GoInt), go._internal.crypto.tls.Tls__cipherrc4._cipherRC4, go._internal.crypto.tls.Tls__macsha1._macSHA1, null) : go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite)]) : go.Slice<go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite>>);
