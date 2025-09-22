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
@:keep @:allow(go._internal.crypto.x509.X509.RevocationList_asInterface) class RevocationList_static_extension {
    @:keep
    @:tdfield
    static public function checkSignatureFrom( _rl:go.Ref<go._internal.crypto.x509.X509_revocationlist.RevocationList>, _parent:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):go.Error {
        @:recv var _rl:go.Ref<go._internal.crypto.x509.X509_revocationlist.RevocationList> = _rl;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2457"
        if ((((@:checkr _parent ?? throw "null pointer dereference").version == ((3 : go.GoInt)) && !(@:checkr _parent ?? throw "null pointer dereference").basicConstraintsValid : Bool) || ((@:checkr _parent ?? throw "null pointer dereference").basicConstraintsValid && !(@:checkr _parent ?? throw "null pointer dereference").isCA : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2459"
            return go.Go.asInterface((new go._internal.crypto.x509.X509_constraintviolationerror.ConstraintViolationError() : go._internal.crypto.x509.X509_constraintviolationerror.ConstraintViolationError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_constraintviolationerrordotconstraintviolationerror.__type__godot_internaldotcryptodotx509dotX509_constraintviolationerrordotConstraintViolationError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2462"
        if ((((@:checkr _parent ?? throw "null pointer dereference").keyUsage != (0 : go._internal.crypto.x509.X509_keyusage.KeyUsage)) && (((@:checkr _parent ?? throw "null pointer dereference").keyUsage & (64 : go._internal.crypto.x509.X509_keyusage.KeyUsage) : go._internal.crypto.x509.X509_keyusage.KeyUsage) == (0 : go._internal.crypto.x509.X509_keyusage.KeyUsage)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2463"
            return go.Go.asInterface((new go._internal.crypto.x509.X509_constraintviolationerror.ConstraintViolationError() : go._internal.crypto.x509.X509_constraintviolationerror.ConstraintViolationError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_constraintviolationerrordotconstraintviolationerror.__type__godot_internaldotcryptodotx509dotX509_constraintviolationerrordotConstraintViolationError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2466"
        if ((@:checkr _parent ?? throw "null pointer dereference").publicKeyAlgorithm == ((0 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2467"
            return go._internal.crypto.x509.X509_errunsupportedalgorithm.errUnsupportedAlgorithm;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L2470"
        return _parent.checkSignature((@:checkr _rl ?? throw "null pointer dereference").signatureAlgorithm, (@:checkr _rl ?? throw "null pointer dereference").rawTBSRevocationList, (@:checkr _rl ?? throw "null pointer dereference").signature);
    }
}
