package go._internal.crypto.x509;
import go._internal.crypto.des.Des;
import go._internal.crypto.aes.Aes;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.utf16.Utf16;
import go._internal.fmt.Fmt;
import go._internal.bytes.Bytes;
import go._internal.encoding.asn1.Asn1;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.net.url.Url;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.encoding.hex.Hex;
import go._internal.crypto.cipher.Cipher;
import go._internal.io.Io;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.crypto.rsa.Rsa;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.sha1.Sha1;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.md5.Md5;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
function _cipherByKey(_key:go._internal.crypto.x509.X509_pemcipher.PEMCipher):go.Ref<go._internal.crypto.x509.X509_t_rfc1423algo.T_rfc1423Algo> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L245"
        if (go._internal.crypto.x509.X509__rfc1423algos._rfc1423Algos != null) for (_i => _ in go._internal.crypto.x509.X509__rfc1423algos._rfc1423Algos) {
            var _alg = (go.Go.setRef(go._internal.crypto.x509.X509__rfc1423algos._rfc1423Algos[(_i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_rfc1423algodott_rfc1423algo.__type__godot_internaldotcryptodotx509dotX509_t_rfc1423algodotT_rfc1423Algo })) : go.Ref<go._internal.crypto.x509.X509_t_rfc1423algo.T_rfc1423Algo>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L247"
            if ((@:checkr _alg ?? throw "null pointer dereference")._cipher == (_key)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L248"
                return _alg;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L251"
        return null;
    }
