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
function _typeAndHashFromSignatureScheme(_signatureAlgorithm:go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme):{ var _0 : go.GoUInt8; var _1 : go._internal.crypto.Crypto_hash.Hash; var _2 : go.Error; } {
        var _sigType = (0 : go.GoUInt8), _hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L99"
        {
            final __value__ = _signatureAlgorithm;
            if (__value__ == ((513 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((1025 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((1281 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((1537 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
                _sigType = (225 : go.GoUInt8);
            } else if (__value__ == ((2052 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((2053 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((2054 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
                _sigType = (226 : go.GoUInt8);
            } else if (__value__ == ((515 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((1027 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((1283 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((1539 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
                _sigType = (227 : go.GoUInt8);
            } else if (__value__ == ((2055 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
                _sigType = (228 : go.GoUInt8);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L109"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go._internal.crypto.Crypto_hash.Hash; var _2 : go.Error; } = { _0 : (0 : go.GoUInt8), _1 : (0u32 : go._internal.crypto.Crypto_hash.Hash), _2 : go._internal.fmt.Fmt_errorf.errorf(("unsupported signature algorithm: %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_signatureAlgorithm, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_signatureschemedotsignaturescheme.__type__godot_internaldotcryptodottlsdotTls_signatureschemedotSignatureScheme), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_signatureschemedotsignaturescheme.__type__godot_internaldotcryptodottlsdotTls_signatureschemedotSignatureScheme))) };
                    _sigType = __tmp__._0;
                    _hash = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L111"
        {
            final __value__ = _signatureAlgorithm;
            if (__value__ == ((513 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((515 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
                _hash = (3u32 : go._internal.crypto.Crypto_hash.Hash);
            } else if (__value__ == ((1025 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((2052 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((1027 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
                _hash = (5u32 : go._internal.crypto.Crypto_hash.Hash);
            } else if (__value__ == ((1281 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((2053 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((1283 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
                _hash = (6u32 : go._internal.crypto.Crypto_hash.Hash);
            } else if (__value__ == ((1537 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((2054 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) || __value__ == ((1539 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
                _hash = (7u32 : go._internal.crypto.Crypto_hash.Hash);
            } else if (__value__ == ((2055 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
                _hash = go._internal.crypto.tls.Tls__directsigning._directSigning;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L123"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go._internal.crypto.Crypto_hash.Hash; var _2 : go.Error; } = { _0 : (0 : go.GoUInt8), _1 : (0u32 : go._internal.crypto.Crypto_hash.Hash), _2 : go._internal.fmt.Fmt_errorf.errorf(("unsupported signature algorithm: %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_signatureAlgorithm, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_signatureschemedotsignaturescheme.__type__godot_internaldotcryptodottlsdotTls_signatureschemedotSignatureScheme), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_signatureschemedotsignaturescheme.__type__godot_internaldotcryptodottlsdotTls_signatureschemedotSignatureScheme))) };
                    _sigType = __tmp__._0;
                    _hash = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L125"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go._internal.crypto.Crypto_hash.Hash; var _2 : go.Error; } = { _0 : _sigType, _1 : _hash, _2 : (null : go.Error) };
            _sigType = __tmp__._0;
            _hash = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
