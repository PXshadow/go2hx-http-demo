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
function newCertPool():go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/cert_pool.go#L60"
        return (go.Go.setRef(({ _byName : (({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoInt>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoInt>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoInt>>) : go.GoMap<go.GoString, go.Slice<go.GoInt>>), _haveSum : (({
            final x = new go.GoMap.GoObjectMap<go._internal.crypto.x509.X509_t_sum224.T_sum224, Bool>();
            x.t = new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_sum224dott_sum224.__type__godot_internaldotcryptodotx509dotX509_t_sum224dotT_sum224);
            x.__defaultValue__ = () -> false;
            {};
            cast x;
        } : go.GoMap<go._internal.crypto.x509.X509_t_sum224.T_sum224, Bool>) : go.GoMap<go._internal.crypto.x509.X509_t_sum224.T_sum224, Bool>) } : go._internal.crypto.x509.X509_certpool.CertPool), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certpooldotcertpool.__type__godot_internaldotcryptodotx509dotX509_certpooldotCertPool })) : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>);
    }
