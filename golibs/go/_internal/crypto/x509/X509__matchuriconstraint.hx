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
function _matchURIConstraint(_uri:go.Ref<go._internal.net.url.Url_url.URL>, _constraint:go.GoString):{ var _0 : Bool; var _1 : go.Error; } {
        var _host = ((@:checkr _uri ?? throw "null pointer dereference").host?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L420"
        if ((_host.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L421"
            return { _0 : false, _1 : go._internal.fmt.Fmt_errorf.errorf(("URI with empty host (%q) cannot be matched against constraints" : go.GoString), new go.AnyInterface((_uri.string() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L424"
        if ((go._internal.strings.Strings_contains.contains(_host?.__copy__(), (":" : go.GoString)) && !go._internal.strings.Strings_hassuffix.hasSuffix(_host?.__copy__(), ("]" : go.GoString)) : Bool)) {
            var _err:go.Error = (null : go.Error);
            {
                var __tmp__ = go._internal.net.Net_splithostport.splitHostPort((@:checkr _uri ?? throw "null pointer dereference").host?.__copy__());
                _host = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L427"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L428"
                return { _0 : false, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L432"
        if (((go._internal.strings.Strings_hasprefix.hasPrefix(_host?.__copy__(), ("[" : go.GoString)) && go._internal.strings.Strings_hassuffix.hasSuffix(_host?.__copy__(), ("]" : go.GoString)) : Bool) || (go._internal.net.Net_parseip.parseIP(_host?.__copy__()) != null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L434"
            return { _0 : false, _1 : go._internal.fmt.Fmt_errorf.errorf(("URI with IP (%q) cannot be matched against constraints" : go.GoString), new go.AnyInterface((_uri.string() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L437"
        return go._internal.crypto.x509.X509__matchdomainconstraint._matchDomainConstraint(_host?.__copy__(), _constraint?.__copy__());
    }
