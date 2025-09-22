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
function parseCertificateRequest(_asn1Data:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.x509.X509_certificaterequest.CertificateRequest>; var _1 : go.Error; } {
        var _csr:go._internal.crypto.x509.X509_t_certificaterequest.T_certificateRequest = ({} : go._internal.crypto.x509.X509_t_certificaterequest.T_certificateRequest);
        var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_asn1Data, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_csr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_certificaterequestdott_certificaterequest.__type__godot_internaldotcryptodotx509dotX509_t_certificaterequestdotT_certificateRequest })) : go.Ref<go._internal.crypto.x509.X509_t_certificaterequest.T_certificateRequest>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_certificaterequestdott_certificaterequest.__type__godot_internaldotcryptodotx509dotX509_t_certificaterequestdotT_certificateRequest), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_certificaterequestdott_certificaterequest.__type__godot_internaldotcryptodotx509dotX509_t_certificaterequestdotT_certificateRequest })))), _rest:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2094"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2095"
            return { _0 : null, _1 : _err };
        } else if ((_rest.length) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2097"
            return { _0 : null, _1 : go.Go.asInterface(({ msg : ("trailing data" : go.GoString) } : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2100"
        return go._internal.crypto.x509.X509__parsecertificaterequest._parseCertificateRequest((go.Go.setRef(_csr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_certificaterequestdott_certificaterequest.__type__godot_internaldotcryptodotx509dotX509_t_certificaterequestdotT_certificateRequest })) : go.Ref<go._internal.crypto.x509.X509_t_certificaterequest.T_certificateRequest>));
    }
