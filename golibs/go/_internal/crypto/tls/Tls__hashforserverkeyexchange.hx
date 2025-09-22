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
function _hashForServerKeyExchange(_sigType:go.GoUInt8, _hashFunc:go._internal.crypto.Crypto_hash.Hash, _version:go.GoUInt16, _slices:haxe.Rest<go.Slice<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        var _slices = new go.Slice<go.Slice<go.GoUInt8>>(_slices.length, 0, ..._slices);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L133"
        if (_sigType == ((228 : go.GoUInt8))) {
            var _signed:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L135"
            if (_slices != null) for (__3 => _slice in _slices) {
                _signed = (_signed.__append__(...(_slice : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L138"
            return _signed;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L140"
        if ((_version >= (771 : go.GoUInt16) : Bool)) {
            var _h = (_hashFunc.new_() : go._internal.hash.Hash_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L142"
            if (_slices != null) for (__3 => _slice in _slices) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L143"
                _h.write(_slice);
            };
            var _digest = _h.sum((null : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L146"
            return _digest;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L148"
        if (_sigType == ((227 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L149"
            return go._internal.crypto.tls.Tls__sha1hash._sha1Hash(_slices);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L151"
        return go._internal.crypto.tls.Tls__md5sha1hash._md5SHA1Hash(_slices);
    }
