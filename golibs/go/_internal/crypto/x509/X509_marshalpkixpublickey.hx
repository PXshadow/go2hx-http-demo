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
function marshalPKIXPublicKey(_pub:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _publicKeyBytes:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _publicKeyAlgorithm:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L155"
        {
            {
                var __tmp__ = go._internal.crypto.x509.X509__marshalpublickey._marshalPublicKey(_pub);
                _publicKeyBytes = @:tmpset0 __tmp__._0;
                _publicKeyAlgorithm = @:tmpset0 __tmp__._1?.__copy__();
                _err = @:tmpset0 __tmp__._2;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L156"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
        };
        var _pkix = ({ algo : _publicKeyAlgorithm?.__copy__(), bitString : ({ bytes : _publicKeyBytes, bitLength : ((8 : go.GoInt) * (_publicKeyBytes.length) : go.GoInt) } : go._internal.encoding.asn1.Asn1_bitstring.BitString) } : go._internal.crypto.x509.X509_t_pkixpublickey.T_pkixPublicKey);
        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_pkix, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkixpublickeydott_pkixpublickey.__type__godot_internaldotcryptodotx509dotX509_t_pkixpublickeydotT_pkixPublicKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkixpublickeydott_pkixpublickey.__type__godot_internaldotcryptodotx509dotX509_t_pkixpublickeydotT_pkixPublicKey))), _ret:go.Slice<go.GoUInt8> = __tmp__._0, __1:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L168"
        return { _0 : _ret, _1 : (null : go.Error) };
    }
