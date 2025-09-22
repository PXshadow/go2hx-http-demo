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
function _parseCSRExtensions(_rawAttributes:go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>):{ var _0 : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>; var _1 : go.Error; } {
        {};
        var _ret:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
        var _requestedExts = (({
            final x = new go.GoMap.GoStringMap<Bool>();
            x.__defaultValue__ = () -> false;
            {};
            x;
        } : go.GoMap<go.GoString, Bool>) : go.GoMap<go.GoString, Bool>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1884"
        if (_rawAttributes != null) for (__1 => _rawAttr in _rawAttributes) {
            var _attr:go._internal.crypto.x509.X509_t__parsecsrextensions___localname___pkcs10attribute_63210.T__parseCSRExtensions___localname___pkcs10Attribute_63210 = ({} : go._internal.crypto.x509.X509_t__parsecsrextensions___localname___pkcs10attribute_63210.T__parseCSRExtensions___localname___pkcs10Attribute_63210);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1886"
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_rawAttr.fullBytes, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_attr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t__parsecsrextensions___localname___pkcs10attribute_63210dott__parsecsrextensions___localname___pkcs10attribute_63210.__type__godot_internaldotcryptodotx509dotX509_t__parsecsrextensions___localname___pkcs10attribute_63210dotT__parseCSRExtensions___localname___pkcs10Attribute_63210 })) : go.Ref<go._internal.crypto.x509.X509_t__parsecsrextensions___localname___pkcs10attribute_63210.T__parseCSRExtensions___localname___pkcs10Attribute_63210>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t__parsecsrextensions___localname___pkcs10attribute_63210dott__parsecsrextensions___localname___pkcs10attribute_63210.__type__godot_internaldotcryptodotx509dotX509_t__parsecsrextensions___localname___pkcs10attribute_63210dotT__parseCSRExtensions___localname___pkcs10Attribute_63210), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t__parsecsrextensions___localname___pkcs10attribute_63210dott__parsecsrextensions___localname___pkcs10attribute_63210.__type__godot_internaldotcryptodotx509dotX509_t__parsecsrextensions___localname___pkcs10attribute_63210dotT__parseCSRExtensions___localname___pkcs10Attribute_63210 })))), _rest:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (((_err != null || (_rest.length) != ((0 : go.GoInt)) : Bool) || (_attr.values.length == (0 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1888"
                    continue;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1891"
            if (!_attr.id.equal(go._internal.crypto.x509.X509__oidextensionrequest._oidExtensionRequest)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1892"
                continue;
            };
            var _extensions:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1896"
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_attr.values[(0 : go.GoInt)].fullBytes, new go.AnyInterface((go.Go.setRef(_extensions, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) })) : go.Ref<go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) })))), __2:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1897"
                    return { _0 : (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : _err };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1899"
            if (_extensions != null) for (__3 => _ext in _extensions) {
                var _oidStr = ((_ext.id.string() : go.GoString)?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1901"
                if ((_requestedExts[_oidStr] ?? false)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1902"
                    return { _0 : (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : go._internal.errors.Errors_new_.new_(("x509: certificate request contains duplicate requested extensions" : go.GoString)) };
                };
                _requestedExts[_oidStr] = true;
            };
            _ret = (_ret.__append__(...(_extensions : Array<go._internal.crypto.x509.pkix.Pkix_extension.Extension>)) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1909"
        return { _0 : _ret, _1 : (null : go.Error) };
    }
