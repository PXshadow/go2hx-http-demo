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
function _parseTime(_der:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.Error; } {
        var _t:go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L171"
        if ((@:checkr _der ?? throw "null pointer dereference").peekASN1Tag((23 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L173"
            if (!_der.readASN1UTCTime((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime })) : go.Ref<go._internal.time.Time_time.Time>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L174"
                return { _0 : _t?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("x509: malformed UTCTime" : go.GoString)) };
            };
        } else if ((@:checkr _der ?? throw "null pointer dereference").peekASN1Tag((24 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L177"
            if (!_der.readASN1GeneralizedTime((go.Go.setRef(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime })) : go.Ref<go._internal.time.Time_time.Time>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L178"
                return { _0 : _t?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("x509: malformed GeneralizedTime" : go.GoString)) };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L181"
            return { _0 : _t?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("x509: unsupported time format" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L183"
        return { _0 : _t?.__copy__(), _1 : (null : go.Error) };
    }
