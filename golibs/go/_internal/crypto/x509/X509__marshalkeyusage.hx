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
function _marshalKeyUsage(_ku:go._internal.crypto.x509.X509_keyusage.KeyUsage):{ var _0 : go._internal.crypto.x509.pkix.Pkix_extension.Extension; var _1 : go.Error; } {
        var _ext = ({ id : go._internal.crypto.x509.X509__oidextensionkeyusage._oidExtensionKeyUsage, critical : true } : go._internal.crypto.x509.pkix.Pkix_extension.Extension);
        var _a:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(2, 2).__setNumber32__();
        _a[(0 : go.GoInt)] = go._internal.crypto.x509.X509__reversebitsinabyte._reverseBitsInAByte((_ku : go.GoUInt8));
        _a[(1 : go.GoInt)] = go._internal.crypto.x509.X509__reversebitsinabyte._reverseBitsInAByte(((_ku >> (8i64 : go.GoUInt64) : go._internal.crypto.x509.X509_keyusage.KeyUsage) : go.GoUInt8));
        var _l = (1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1325"
        if (_a[(1 : go.GoInt)] != ((0 : go.GoUInt8))) {
            _l = (2 : go.GoInt);
        };
        var _bitString = (_a.__slice__(0, _l) : go.Slice<go.GoUInt8>);
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(({ bytes : _bitString, bitLength : go._internal.crypto.x509.X509__asn1bitlength._asn1BitLength(_bitString) } : go._internal.encoding.asn1.Asn1_bitstring.BitString), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString)));
            _ext.value = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1332"
        return { _0 : _ext?.__copy__(), _1 : _err };
    }
