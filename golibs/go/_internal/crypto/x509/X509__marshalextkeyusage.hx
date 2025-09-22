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
function _marshalExtKeyUsage(_extUsages:go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>, _unknownUsages:go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>):{ var _0 : go._internal.crypto.x509.pkix.Pkix_extension.Extension; var _1 : go.Error; } {
        var _ext = ({ id : go._internal.crypto.x509.X509__oidextensionextendedkeyusage._oidExtensionExtendedKeyUsage } : go._internal.crypto.x509.pkix.Pkix_extension.Extension);
        var _oids = (new go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>(((_extUsages.length) + (_unknownUsages.length) : go.GoInt).toBasic(), 0) : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1339"
        if (_extUsages != null) for (_i => _u in _extUsages) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1340"
            {
                var __tmp__ = go._internal.crypto.x509.X509__oidfromextkeyusage._oidFromExtKeyUsage(_u), _oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    _oids[(_i : go.GoInt)] = _oid;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1343"
                    return { _0 : _ext?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("x509: unknown extended key usage" : go.GoString)) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1347"
        (_oids.__slice__((_extUsages.length)) : go.Slice<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>).__copyTo__(_unknownUsages);
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(_oids, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }))));
            _ext.value = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1351"
        return { _0 : _ext?.__copy__(), _1 : _err };
    }
