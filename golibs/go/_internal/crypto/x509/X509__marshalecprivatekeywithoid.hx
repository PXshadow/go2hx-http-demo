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
function _marshalECPrivateKeyWithOID(_key:go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>, _oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L58"
        if (!(@:checkr _key ?? throw "null pointer dereference").publicKey.curve.isOnCurve((@:checkr _key ?? throw "null pointer dereference").publicKey.x, (@:checkr _key ?? throw "null pointer dereference").publicKey.y)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L59"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("invalid elliptic key public key" : go.GoString)) };
        };
        var _privateKey = (new go.Slice<go.GoUInt8>(((((@:checkr _key ?? throw "null pointer dereference").publicKey.curve.params().n.bitLen() + (7 : go.GoInt) : go.GoInt)) / (8 : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L62"
        return go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(({ version : (1 : go.GoInt), privateKey : (@:checkr _key ?? throw "null pointer dereference").d.fillBytes(_privateKey), namedCurveOID : _oid, publicKey : ({ bytes : go._internal.crypto.elliptic.Elliptic_marshal.marshal((@:checkr _key ?? throw "null pointer dereference").publicKey.curve, (@:checkr _key ?? throw "null pointer dereference").publicKey.x, (@:checkr _key ?? throw "null pointer dereference").publicKey.y) } : go._internal.encoding.asn1.Asn1_bitstring.BitString) } : go._internal.crypto.x509.X509_t_ecprivatekey.T_ecPrivateKey), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey)));
    }
