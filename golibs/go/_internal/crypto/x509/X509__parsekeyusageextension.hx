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
function _parseKeyUsageExtension(_der:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_):{ var _0 : go._internal.crypto.x509.X509_keyusage.KeyUsage; var _1 : go.Error; } {
        var _usageBits:go._internal.encoding.asn1.Asn1_bitstring.BitString = ({} : go._internal.encoding.asn1.Asn1_bitstring.BitString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L321"
        if (!_der.readASN1BitString((go.Go.setRef(_usageBits, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString })) : go.Ref<go._internal.encoding.asn1.Asn1_bitstring.BitString>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L322"
            return { _0 : (0 : go._internal.crypto.x509.X509_keyusage.KeyUsage), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid key usage" : go.GoString)) };
        };
        var _usage:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L326"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (9 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L327"
                if (_usageBits.at(_i) != ((0 : go.GoInt))) {
                    _usage = (_usage | (((1 : go.GoInt) << (_i : go.GoUInt) : go.GoInt)) : go.GoInt);
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L331"
        return { _0 : (_usage : go._internal.crypto.x509.X509_keyusage.KeyUsage), _1 : (null : go.Error) };
    }
