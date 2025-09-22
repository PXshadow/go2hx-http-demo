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
@:structInit @:using(go._internal.crypto.x509.X509_verifyoptions_static_extension.VerifyOptions_static_extension) @:using(go._internal.crypto.x509.X509_verifyoptions_static_extension.VerifyOptions_static_extension) class VerifyOptions {
    public var dNSName : go.GoString = "";
    public var intermediates : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = (null : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>);
    public var roots : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> = (null : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>);
    public var currentTime : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var keyUsages : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage> = (null : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>);
    public var maxConstraintComparisions : go.GoInt = 0;
    public function new(?dNSName:go.GoString, ?intermediates:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>, ?roots:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>, ?currentTime:go._internal.time.Time_time.Time, ?keyUsages:go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>, ?maxConstraintComparisions:go.GoInt) {
        if (dNSName != null) this.dNSName = dNSName;
        if (intermediates != null) this.intermediates = intermediates;
        if (roots != null) this.roots = roots;
        if (currentTime != null) this.currentTime = currentTime;
        if (keyUsages != null) this.keyUsages = keyUsages;
        if (maxConstraintComparisions != null) this.maxConstraintComparisions = maxConstraintComparisions;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "dNSName", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "intermediates", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certpooldotcertpool.__type__godot_internaldotcryptodotx509dotX509_certpooldotCertPool }) }, optional : false }, { name : "roots", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certpooldotcertpool.__type__godot_internaldotcryptodotx509dotX509_certpooldotCertPool }) }, optional : false }, { name : "currentTime", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }, { name : "keyUsages", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_extkeyusagedotextkeyusage.__type__godot_internaldotcryptodotx509dotX509_extkeyusagedotExtKeyUsage }) }, optional : false }, { name : "maxConstraintComparisions", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new VerifyOptions(dNSName, intermediates, roots, currentTime, keyUsages, maxConstraintComparisions);
    }
}
