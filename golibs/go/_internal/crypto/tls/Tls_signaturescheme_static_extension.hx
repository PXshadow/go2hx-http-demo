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
@:keep @:allow(go._internal.crypto.tls.Tls.SignatureScheme_asInterface) class SignatureScheme_static_extension {
    @:keep
    @:tdfield
    static public function string( _i:go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme):go.GoString {
        @:recv var _i:go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common_string.go#L42"
        if (_i == ((513 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common_string.go#L44"
            return ("PKCS1WithSHA1" : go.GoString);
        } else if (_i == ((515 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common_string.go#L46"
            return ("ECDSAWithSHA1" : go.GoString);
        } else if (_i == ((1025 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common_string.go#L48"
            return ("PKCS1WithSHA256" : go.GoString);
        } else if (_i == ((1027 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common_string.go#L50"
            return ("ECDSAWithP256AndSHA256" : go.GoString);
        } else if (_i == ((1281 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common_string.go#L52"
            return ("PKCS1WithSHA384" : go.GoString);
        } else if (_i == ((1283 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common_string.go#L54"
            return ("ECDSAWithP384AndSHA384" : go.GoString);
        } else if (_i == ((1537 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common_string.go#L56"
            return ("PKCS1WithSHA512" : go.GoString);
        } else if (_i == ((1539 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common_string.go#L58"
            return ("ECDSAWithP521AndSHA512" : go.GoString);
        } else if ((((2052 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) <= _i : Bool) && (_i <= (2055 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) : Bool) : Bool)) {
            _i = (_i - ((2052 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)) : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common_string.go#L61"
            return (("PSSWithSHA256PSSWithSHA384PSSWithSHA512Ed25519" : go.GoString).__slice__(go._internal.crypto.tls.Tls___signaturescheme_index_8.__SignatureScheme_index_8[(_i : go.GoInt)], go._internal.crypto.tls.Tls___signaturescheme_index_8.__SignatureScheme_index_8[((_i + (1 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme) : go.GoInt)]) : go.GoString)?.__copy__();
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common_string.go#L63"
            return ((("SignatureScheme(" : go.GoString) + go._internal.strconv.Strconv_formatint.formatInt((_i : go.GoInt64), (10 : go.GoInt))?.__copy__() : go.GoString) + (")" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
        };
    }
}
