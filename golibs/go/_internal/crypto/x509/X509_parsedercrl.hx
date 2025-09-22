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
function parseDERCRL(_derBytes:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList>; var _1 : go.Error; } {
        var _certList = (go.Go.setRef(({} : go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_certificatelistdotcertificatelist.__type__godot_internaldotcryptodotx509dotpkixdotPkix_certificatelistdotCertificateList })) : go.Ref<go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1698"
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_derBytes, new go.AnyInterface(go.Go.asInterface(_certList, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_certificatelistdotcertificatelist.__type__godot_internaldotcryptodotx509dotpkixdotPkix_certificatelistdotCertificateList), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_certificatelistdotcertificatelist.__type__godot_internaldotcryptodotx509dotpkixdotPkix_certificatelistdotCertificateList })))), _rest:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1699"
                return { _0 : null, _1 : _err };
            } else if ((_rest.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1701"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: trailing data after CRL" : go.GoString)) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1703"
        return { _0 : _certList, _1 : (null : go.Error) };
    }
