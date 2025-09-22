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
function _parseSANExtension(_der:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_):{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go.GoString>; var _2 : go.Slice<go._internal.net.Net_ip.IP>; var _3 : go.Slice<go.Ref<go._internal.net.url.Url_url.URL>>; var _4 : go.Error; } {
        var _dnsNames = (null : go.Slice<go.GoString>), _emailAddresses = (null : go.Slice<go.GoString>), _ipAddresses = (null : go.Slice<go._internal.net.Net_ip.IP>), _uris = (null : go.Slice<go.Ref<go._internal.net.url.Url_url.URL>>), _err = (null : go.Error);
        _err = go._internal.crypto.x509.X509__foreachsan._forEachSAN(_der, function(_tag:go.GoInt, _data:go.Slice<go.GoUInt8>):go.Error {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L375"
            {
                final __value__ = _tag;
                if (__value__ == ((1 : go.GoInt))) {
                    var _email = ((_data : go.GoString)?.__copy__() : go.GoString);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L378"
                    {
                        var _err = (go._internal.crypto.x509.X509__isia5string._isIA5String(_email?.__copy__()) : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L379"
                            return go._internal.errors.Errors_new_.new_(("x509: SAN rfc822Name is malformed" : go.GoString));
                        };
                    };
                    _emailAddresses = (_emailAddresses.__append__(_email?.__copy__()) : go.Slice<go.GoString>);
                } else if (__value__ == ((2 : go.GoInt))) {
                    var _name = ((_data : go.GoString)?.__copy__() : go.GoString);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L384"
                    {
                        var _err = (go._internal.crypto.x509.X509__isia5string._isIA5String(_name?.__copy__()) : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L385"
                            return go._internal.errors.Errors_new_.new_(("x509: SAN dNSName is malformed" : go.GoString));
                        };
                    };
                    _dnsNames = (_dnsNames.__append__((_name : go.GoString)?.__copy__()) : go.Slice<go.GoString>);
                } else if (__value__ == ((6 : go.GoInt))) {
                    var _uriStr = ((_data : go.GoString)?.__copy__() : go.GoString);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L390"
                    {
                        var _err = (go._internal.crypto.x509.X509__isia5string._isIA5String(_uriStr?.__copy__()) : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L391"
                            return go._internal.errors.Errors_new_.new_(("x509: SAN uniformResourceIdentifier is malformed" : go.GoString));
                        };
                    };
                    var __tmp__ = go._internal.net.url.Url_parse.parse(_uriStr?.__copy__()), _uri:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L394"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L395"
                        return go._internal.fmt.Fmt_errorf.errorf(("x509: cannot parse URI %q: %s" : go.GoString), new go.AnyInterface(_uriStr, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), ({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L397"
                    if ((((@:checkr _uri ?? throw "null pointer dereference").host.length) > (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L398"
                        {
                            var __tmp__ = go._internal.crypto.x509.X509__domaintoreverselabels._domainToReverseLabels((@:checkr _uri ?? throw "null pointer dereference").host?.__copy__()), __1:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                            if (!_ok) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L399"
                                return go._internal.fmt.Fmt_errorf.errorf(("x509: cannot parse URI %q: invalid domain" : go.GoString), new go.AnyInterface(_uriStr, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                            };
                        };
                    };
                    _uris = (_uris.__append__(_uri) : go.Slice<go.Ref<go._internal.net.url.Url_url.URL>>);
                } else if (__value__ == ((7 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L404"
                    {
                        final __value__ = (_data.length);
                        if (__value__ == ((4 : go.GoInt)) || __value__ == ((16 : go.GoInt))) {
                            _ipAddresses = (_ipAddresses.__append__(_data) : go.Slice<go._internal.net.Net_ip.IP>);
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L408"
                            return go._internal.errors.Errors_new_.new_((("x509: cannot parse IP address of length " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((_data.length))?.__copy__() : go.GoString)?.__copy__());
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L412"
            return (null : go.Error);
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L415"
        return { _0 : _dnsNames, _1 : _emailAddresses, _2 : _ipAddresses, _3 : _uris, _4 : _err };
    }
