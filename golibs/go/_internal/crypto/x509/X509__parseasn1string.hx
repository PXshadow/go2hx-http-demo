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
function _parseASN1String(_tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag, _value:go.Slice<go.GoUInt8>):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L60"
        {
            final __value__ = _tag;
            if (__value__ == ((20 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L62"
                return { _0 : (_value : go.GoString)?.__copy__(), _1 : (null : go.Error) };
            } else if (__value__ == ((19 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L64"
                if (_value != null) for (__1 => _b in _value) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L65"
                    if (!go._internal.crypto.x509.X509__isprintable._isPrintable(_b)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L66"
                        return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("invalid PrintableString" : go.GoString)) };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L69"
                return { _0 : (_value : go.GoString)?.__copy__(), _1 : (null : go.Error) };
            } else if (__value__ == ((12 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L71"
                if (!go._internal.unicode.utf8.Utf8_valid.valid(_value)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L72"
                    return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("invalid UTF-8 string" : go.GoString)) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L74"
                return { _0 : (_value : go.GoString)?.__copy__(), _1 : (null : go.Error) };
            } else if (__value__ == ((30 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L76"
                if (((_value.length) % (2 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L77"
                    return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("invalid BMPString" : go.GoString)) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L81"
                {
                    var _l = (_value.length : go.GoInt);
                    if ((((_l >= (2 : go.GoInt) : Bool) && _value[(_l - (1 : go.GoInt) : go.GoInt)] == ((0 : go.GoUInt8)) : Bool) && (_value[(_l - (2 : go.GoInt) : go.GoInt)] == (0 : go.GoUInt8)) : Bool)) {
                        _value = (_value.__slice__(0, (_l - (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
                    };
                };
                var _s = (new go.Slice<go.GoUInt16>((0 : go.GoInt).toBasic(), ((_value.length) / (2 : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt16>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L86"
                while (((_value.length) > (0 : go.GoInt) : Bool)) {
                    _s = (_s.__append__((((_value[(0 : go.GoInt)] : go.GoUInt16) << (8i64 : go.GoUInt64) : go.GoUInt16) + (_value[(1 : go.GoInt)] : go.GoUInt16) : go.GoUInt16)) : go.Slice<go.GoUInt16>);
                    _value = (_value.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L91"
                return { _0 : (go._internal.unicode.utf16.Utf16_decode.decode(_s) : go.GoString)?.__copy__(), _1 : (null : go.Error) };
            } else if (__value__ == ((22 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                var _s = ((_value : go.GoString)?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L94"
                if (go._internal.crypto.x509.X509__isia5string._isIA5String(_s?.__copy__()) != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L95"
                    return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("invalid IA5String" : go.GoString)) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L97"
                return { _0 : _s?.__copy__(), _1 : (null : go.Error) };
            } else if (__value__ == ((18 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L99"
                if (_value != null) for (__1 => _b in _value) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L100"
                    if (!(((((48 : go.GoUInt8) <= _b : Bool) && (_b <= (57 : go.GoUInt8) : Bool) : Bool) || (_b == (32 : go.GoUInt8)) : Bool))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L101"
                        return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("invalid NumericString" : go.GoString)) };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L104"
                return { _0 : (_value : go.GoString)?.__copy__(), _1 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L106"
        return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.fmt.Fmt_errorf.errorf(("unsupported string type: %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_tag, _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotasn1dotasn1_tagdottag.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotasn1dotAsn1_tagdotTag), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotasn1dotasn1_tagdottag.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotasn1dotAsn1_tagdotTag))) };
    }
