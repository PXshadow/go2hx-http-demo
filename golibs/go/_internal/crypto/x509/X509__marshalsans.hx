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
function _marshalSANs(_dnsNames:go.Slice<go.GoString>, _emailAddresses:go.Slice<go.GoString>, _ipAddresses:go.Slice<go._internal.net.Net_ip.IP>, _uris:go.Slice<go.Ref<go._internal.net.url.Url_url.URL>>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _derBytes = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        var _rawValues:go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue> = (null : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1054"
        if (_dnsNames != null) for (__1 => _name in _dnsNames) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1055"
            {
                var _err = (go._internal.crypto.x509.X509__isia5string._isIA5String(_name?.__copy__()) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1056"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                        _derBytes = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            _rawValues = (_rawValues.__append__(({ tag : (2 : go.GoInt), class_ : (2 : go.GoInt), bytes : (_name : go.Slice<go.GoUInt8>) } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue)) : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1060"
        if (_emailAddresses != null) for (__2 => _email in _emailAddresses) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1061"
            {
                var _err = (go._internal.crypto.x509.X509__isia5string._isIA5String(_email?.__copy__()) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1062"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                        _derBytes = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            _rawValues = (_rawValues.__append__(({ tag : (1 : go.GoInt), class_ : (2 : go.GoInt), bytes : (_email : go.Slice<go.GoUInt8>) } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue)) : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1066"
        if (_ipAddresses != null) for (__3 => _rawIP in _ipAddresses) {
            var _ip = (_rawIP.to4() : go._internal.net.Net_ip.IP);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1069"
            if (_ip == null) {
                _ip = _rawIP;
            };
            _rawValues = (_rawValues.__append__(({ tag : (7 : go.GoInt), class_ : (2 : go.GoInt), bytes : _ip } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue)) : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1074"
        if (_uris != null) for (__4 => _uri in _uris) {
            var _uriStr = ((_uri.string() : go.GoString)?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1076"
            {
                var _err = (go._internal.crypto.x509.X509__isia5string._isIA5String(_uriStr?.__copy__()) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1077"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                        _derBytes = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            _rawValues = (_rawValues.__append__(({ tag : (6 : go.GoInt), class_ : (2 : go.GoInt), bytes : (_uriStr : go.Slice<go.GoUInt8>) } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue)) : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1081"
        return ({
            @:explicitConversion final __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(_rawValues, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue }))));
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
