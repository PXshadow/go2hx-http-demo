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
function _addBytesWithLength(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.Slice<go.GoUInt8>, _n:go.GoInt):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L26"
        _b.addValue(go.Go.asInterface((function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):go.Error {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L27"
            if ((_v.length) != (_n)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L28"
                return go._internal.fmt.Fmt_errorf.errorf(("invalid value length: expected %d, got %d" : go.GoString), new go.AnyInterface(_n, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface((_v.length), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L30"
            _b.addBytes(_v);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L31"
            return (null : go.Error);
        } : go._internal.crypto.tls.Tls_t_marshalingfunction.T_marshalingFunction), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_marshalingfunctiondott_marshalingfunction.__type__godot_internaldotcryptodottlsdotTls_t_marshalingfunctiondotT_marshalingFunction));
    }
