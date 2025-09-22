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
function _newFinishedHash(_version:go.GoUInt16, _cipherSuite:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite>):go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash {
        var _buffer:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L154"
        if ((_version >= (771 : go.GoUInt16) : Bool)) {
            _buffer = (new go.Slice<go.GoUInt8>(0, 0, ...[]).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        var __tmp__ = go._internal.crypto.tls.Tls__prfandhashforversion._prfAndHashForVersion(_version, _cipherSuite), _prf:(go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>) -> Void = __tmp__._0, _hash:go._internal.crypto.Crypto_hash.Hash = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L159"
        if (_hash != ((0u32 : go._internal.crypto.Crypto_hash.Hash))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L160"
            return (new go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash(_hash.new_(), _hash.new_(), (null : go._internal.hash.Hash_hash.Hash), (null : go._internal.hash.Hash_hash.Hash), _buffer, _version, _prf) : go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L163"
        return (new go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash(go._internal.crypto.sha1.Sha1_new_.new_(), go._internal.crypto.sha1.Sha1_new_.new_(), go._internal.crypto.md5.Md5_new_.new_(), go._internal.crypto.md5.Md5_new_.new_(), _buffer, _version, _prf) : go._internal.crypto.tls.Tls_t_finishedhash.T_finishedHash);
    }
