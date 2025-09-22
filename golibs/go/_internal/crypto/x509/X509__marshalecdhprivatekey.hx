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
function _marshalECDHPrivateKey(_key:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L73"
        return go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(({ version : (1 : go.GoInt), privateKey : _key.bytes(), publicKey : ({ bytes : _key.publicKey().bytes() } : go._internal.encoding.asn1.Asn1_bitstring.BitString) } : go._internal.crypto.x509.X509_t_ecprivatekey.T_ecPrivateKey), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey)));
    }
