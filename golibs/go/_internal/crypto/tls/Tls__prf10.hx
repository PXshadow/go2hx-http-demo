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
function _prf10(_result:go.Slice<go.GoUInt8>, _secret:go.Slice<go.GoUInt8>, _label:go.Slice<go.GoUInt8>, _seed:go.Slice<go.GoUInt8>):Void {
        var _hashSHA1 = (go._internal.crypto.sha1.Sha1_new_.new_ : () -> go._internal.hash.Hash_hash.Hash);
        var _hashMD5 = (go._internal.crypto.md5.Md5_new_.new_ : () -> go._internal.hash.Hash_hash.Hash);
        var _labelAndSeed = (new go.Slice<go.GoUInt8>(((_label.length) + (_seed.length) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L53"
        _labelAndSeed.__copyTo__(_label);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L54"
        (_labelAndSeed.__slice__((_label.length)) : go.Slice<go.GoUInt8>).__copyTo__(_seed);
        var __tmp__ = go._internal.crypto.tls.Tls__splitpremastersecret._splitPreMasterSecret(_secret), _s1:go.Slice<go.GoUInt8> = __tmp__._0, _s2:go.Slice<go.GoUInt8> = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L57"
        go._internal.crypto.tls.Tls__phash._pHash(_result, _s1, _labelAndSeed, _hashMD5);
        var _result2 = (new go.Slice<go.GoUInt8>((_result.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L59"
        go._internal.crypto.tls.Tls__phash._pHash(_result2, _s2, _labelAndSeed, _hashSHA1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L61"
        if (_result2 != null) for (_i => _b in _result2) {
            _result[(_i : go.GoInt)] = (_result[(_i : go.GoInt)] ^ (_b) : go.GoUInt8);
        };
    }
