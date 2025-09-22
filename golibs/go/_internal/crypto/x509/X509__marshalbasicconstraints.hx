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
function _marshalBasicConstraints(_isCA:Bool, _maxPathLen:go.GoInt, _maxPathLenZero:Bool):{ var _0 : go._internal.crypto.x509.pkix.Pkix_extension.Extension; var _1 : go.Error; } {
        var _ext = ({ id : go._internal.crypto.x509.X509__oidextensionbasicconstraints._oidExtensionBasicConstraints, critical : true } : go._internal.crypto.x509.pkix.Pkix_extension.Extension);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1359"
        if (((_maxPathLen == (0 : go.GoInt)) && !_maxPathLenZero : Bool)) {
            _maxPathLen = (-1 : go.GoInt);
        };
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface((new go._internal.crypto.x509.X509_t_basicconstraints.T_basicConstraints(_isCA, _maxPathLen) : go._internal.crypto.x509.X509_t_basicconstraints.T_basicConstraints), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_basicconstraintsdott_basicconstraints.__type__godot_internaldotcryptodotx509dotX509_t_basicconstraintsdotT_basicConstraints), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_basicconstraintsdott_basicconstraints.__type__godot_internaldotcryptodotx509dotX509_t_basicconstraintsdotT_basicConstraints)));
            _ext.value = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1364"
        return { _0 : _ext?.__copy__(), _1 : _err };
    }
