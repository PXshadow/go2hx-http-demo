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
function _legacyTypeAndHashFromPublicKey(_pub:go._internal.crypto.Crypto_publickey.PublicKey):{ var _0 : go.GoUInt8; var _1 : go._internal.crypto.Crypto_hash.Hash; var _2 : go.Error; } {
        var _sigType = (0 : go.GoUInt8), _hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L132"
        {
            final __type__ = _pub;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L134"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go._internal.crypto.Crypto_hash.Hash; var _2 : go.Error; } = { _0 : (225 : go.GoUInt8), _1 : (8u32 : go._internal.crypto.Crypto_hash.Hash), _2 : (null : go.Error) };
                    _sigType = __tmp__._0;
                    _hash = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L136"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go._internal.crypto.Crypto_hash.Hash; var _2 : go.Error; } = { _0 : (227 : go.GoUInt8), _1 : (3u32 : go._internal.crypto.Crypto_hash.Hash), _2 : (null : go.Error) };
                    _sigType = __tmp__._0;
                    _hash = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L142"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go._internal.crypto.Crypto_hash.Hash; var _2 : go.Error; } = { _0 : (0 : go.GoUInt8), _1 : (0u32 : go._internal.crypto.Crypto_hash.Hash), _2 : go._internal.fmt.Fmt_errorf.errorf(("tls: Ed25519 public keys are not supported before TLS 1.2" : go.GoString)) };
                    _sigType = __tmp__._0;
                    _hash = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L144"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go._internal.crypto.Crypto_hash.Hash; var _2 : go.Error; } = { _0 : (0 : go.GoUInt8), _1 : (0u32 : go._internal.crypto.Crypto_hash.Hash), _2 : go._internal.fmt.Fmt_errorf.errorf(("tls: unsupported public key: %T" : go.GoString), _pub) };
                    _sigType = __tmp__._0;
                    _hash = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
    }
