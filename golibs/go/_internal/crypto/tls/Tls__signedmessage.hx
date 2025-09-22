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
function _signedMessage(_sigHash:go._internal.crypto.Crypto_hash.Hash, _context:go.GoString, _transcript:go._internal.hash.Hash_hash.Hash):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L82"
        if (_sigHash == (go._internal.crypto.tls.Tls__directsigning._directSigning)) {
            var _b = (go.Go.setRef((new go._internal.bytes.Bytes_buffer.Buffer() : go._internal.bytes.Bytes_buffer.Buffer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L84"
            _b.write(go._internal.crypto.tls.Tls__signaturepadding._signaturePadding);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L85"
            go._internal.io.Io_writestring.writeString(go.Go.asInterface(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), _context?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L86"
            _b.write(_transcript.sum((null : go.Slice<go.GoUInt8>)));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L87"
            return _b.bytes();
        };
        var _h = (_sigHash.new_() : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L90"
        _h.write(go._internal.crypto.tls.Tls__signaturepadding._signaturePadding);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L91"
        go._internal.io.Io_writestring.writeString(_h, _context?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L92"
        _h.write(_transcript.sum((null : go.Slice<go.GoUInt8>)));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L93"
        return _h.sum((null : go.Slice<go.GoUInt8>));
    }
