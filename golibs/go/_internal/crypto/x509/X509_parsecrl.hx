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
function parseCRL(_crlBytes:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1684"
        if (go._internal.bytes.Bytes_hasprefix.hasPrefix(_crlBytes, go._internal.crypto.x509.X509__pemcrlprefix._pemCRLPrefix)) {
            var __tmp__ = go._internal.encoding.pem.Pem_decode.decode(_crlBytes), _block:go.Ref<go._internal.encoding.pem.Pem_block.Block> = __tmp__._0, __1:go.Slice<go.GoUInt8> = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1686"
            if ((({
                final value = _block;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _block ?? throw "null pointer dereference").type == go._internal.crypto.x509.X509__pemtype._pemType) : Bool)) {
                _crlBytes = (@:checkr _block ?? throw "null pointer dereference").bytes;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1690"
        return go._internal.crypto.x509.X509_parsedercrl.parseDERCRL(_crlBytes);
    }
