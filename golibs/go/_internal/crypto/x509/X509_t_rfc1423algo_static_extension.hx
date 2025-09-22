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
@:keep @:allow(go._internal.crypto.x509.X509.T_rfc1423Algo_asInterface) class T_rfc1423Algo_static_extension {
    @:keep
    @:tdfield
    static public function _deriveKey( _c:go._internal.crypto.x509.X509_t_rfc1423algo.T_rfc1423Algo, _password:go.Slice<go.GoUInt8>, _salt:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _c:go._internal.crypto.x509.X509_t_rfc1423algo.T_rfc1423Algo = _c?.__copy__();
        var _hash = (go._internal.crypto.md5.Md5_new_.new_() : go._internal.hash.Hash_hash.Hash);
        var _out = (new go.Slice<go.GoUInt8>((_c._keySize : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _digest:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L87"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_out.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L88"
                _hash.reset();
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L89"
                _hash.write(_digest);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L90"
                _hash.write(_password);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L91"
                _hash.write(_salt);
_digest = _hash.sum((_digest.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>));
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L93"
                (_out.__slice__(_i) : go.Slice<go.GoUInt8>).__copyTo__(_digest);
                _i = (_i + ((_digest.length)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pem_decrypt.go#L95"
        return _out;
    }
}
