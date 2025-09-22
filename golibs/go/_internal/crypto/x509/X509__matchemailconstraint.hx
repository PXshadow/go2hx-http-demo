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
function _matchEmailConstraint(_mailbox:go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox, _constraint:go.GoString):{ var _0 : Bool; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L397"
        if (go._internal.strings.Strings_contains.contains(_constraint?.__copy__(), ("@" : go.GoString))) {
            var __tmp__ = go._internal.crypto.x509.X509__parserfc2821mailbox._parseRFC2821Mailbox(_constraint?.__copy__()), _constraintMailbox:go._internal.crypto.x509.X509_t_rfc2821mailbox.T_rfc2821Mailbox = __tmp__._0, _ok:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L399"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L400"
                return { _0 : false, _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: internal error: cannot parse constraint %q" : go.GoString), new go.AnyInterface(_constraint, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L402"
            return { _0 : ((_mailbox._local == _constraintMailbox._local) && go._internal.strings.Strings_equalfold.equalFold(_mailbox._domain?.__copy__(), _constraintMailbox._domain?.__copy__()) : Bool), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L407"
        return go._internal.crypto.x509.X509__matchdomainconstraint._matchDomainConstraint(_mailbox._domain?.__copy__(), _constraint?.__copy__());
    }
