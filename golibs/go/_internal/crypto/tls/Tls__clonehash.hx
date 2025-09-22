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
function _cloneHash(_in:go._internal.hash.Hash_hash.Hash, _h:go._internal.crypto.Crypto_hash.Hash):go._internal.hash.Hash_hash.Hash {
        {};
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _in;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t__clonehash___localname___binarymarshaler_12373dott__clonehash___localname___binarymarshaler_12373.__type__godot_internaldotcryptodottlsdotTls_t__clonehash___localname___binarymarshaler_12373dotT__cloneHash___localname___binaryMarshaler_12373) : go._internal.crypto.tls.Tls_t__clonehash___localname___binarymarshaler_12373.T__cloneHash___localname___binaryMarshaler_12373), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.crypto.tls.Tls_t__clonehash___localname___binarymarshaler_12373.T__cloneHash___localname___binaryMarshaler_12373), _1 : false };
        }, _marshaler = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L404"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L405"
            return (null : go._internal.hash.Hash_hash.Hash);
        };
        var __tmp__ = _marshaler.marshalBinary(), _state:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L408"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L409"
            return (null : go._internal.hash.Hash_hash.Hash);
        };
        var _out = (_h.new_() : go._internal.hash.Hash_hash.Hash);
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _out;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t__clonehash___localname___binarymarshaler_12373dott__clonehash___localname___binarymarshaler_12373.__type__godot_internaldotcryptodottlsdotTls_t__clonehash___localname___binarymarshaler_12373dotT__cloneHash___localname___binaryMarshaler_12373) : go._internal.crypto.tls.Tls_t__clonehash___localname___binarymarshaler_12373.T__cloneHash___localname___binaryMarshaler_12373), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.crypto.tls.Tls_t__clonehash___localname___binarymarshaler_12373.T__cloneHash___localname___binaryMarshaler_12373), _1 : false };
        }, _unmarshaler = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L413"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L414"
            return (null : go._internal.hash.Hash_hash.Hash);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L416"
        {
            var _err = (_unmarshaler.unmarshalBinary(_state) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L417"
                return (null : go._internal.hash.Hash_hash.Hash);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L419"
        return _out;
    }
