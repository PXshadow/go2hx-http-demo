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
function _ekmFromMasterSecret(_version:go.GoUInt16, _suite:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite>, _masterSecret:go.Slice<go.GoUInt8>, _clientRandom:go.Slice<go.GoUInt8>, _serverRandom:go.Slice<go.GoUInt8>):(go.GoString, go.Slice<go.GoUInt8>, go.GoInt) -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L264"
        return function(_label:go.GoString, _context:go.Slice<go.GoUInt8>, _length:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L265"
            {
                final __value__ = _label;
                if (__value__ == (("client finished" : go.GoString)) || __value__ == (("server finished" : go.GoString)) || __value__ == (("master secret" : go.GoString)) || __value__ == (("key expansion" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L268"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("crypto/tls: reserved ExportKeyingMaterial label: %s" : go.GoString), new go.AnyInterface(_label, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                };
            };
            var _seedLen = ((_serverRandom.length) + (_clientRandom.length) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L272"
            if (_context != null) {
                _seedLen = (_seedLen + (((2 : go.GoInt) + (_context.length) : go.GoInt)) : go.GoInt);
            };
            var _seed = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), _seedLen).__setNumber32__() : go.Slice<go.GoUInt8>);
            _seed = (_seed.__append__(...(_clientRandom : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            _seed = (_seed.__append__(...(_serverRandom : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L280"
            if (_context != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L281"
                if (((_context.length) >= (65536 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L282"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("crypto/tls: ExportKeyingMaterial context too long" : go.GoString)) };
                };
                _seed = (_seed.__append__((((_context.length) >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8), (_context.length : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                _seed = (_seed.__append__(...(_context : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            };
            var _keyMaterial = (new go.Slice<go.GoUInt8>((_length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L289"
            go._internal.crypto.tls.Tls__prfforversion._prfForVersion(_version, _suite)(_keyMaterial, _masterSecret, (_label : go.Slice<go.GoUInt8>), _seed);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L290"
            return { _0 : _keyMaterial, _1 : (null : go.Error) };
        };
    }
