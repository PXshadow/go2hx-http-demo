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
@:structInit @:using(go._internal.crypto.x509.X509_t_pssparameters_static_extension.T_pssParameters_static_extension) @:using(go._internal.crypto.x509.X509_t_pssparameters_static_extension.T_pssParameters_static_extension) class T_pssParameters {
    @:tag("`asn1:\"explicit,tag:0\"`")
    public var hash : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
    @:tag("`asn1:\"explicit,tag:1\"`")
    public var mGF : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
    @:tag("`asn1:\"explicit,tag:2\"`")
    public var saltLength : go.GoInt = 0;
    @:tag("`asn1:\"optional,explicit,tag:3,default:1\"`")
    public var trailerField : go.GoInt = 0;
    public function new(?hash:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier, ?mGF:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier, ?saltLength:go.GoInt, ?trailerField:go.GoInt) {
        if (hash != null) this.hash = hash;
        if (mGF != null) this.mGF = mGF;
        if (saltLength != null) this.saltLength = saltLength;
        if (trailerField != null) this.trailerField = trailerField;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "hash", embedded : false, tag : "`asn1:\"explicit,tag:0\"`", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_algorithmidentifierdotalgorithmidentifier.__type__godot_internaldotcryptodotx509dotpkixdotPkix_algorithmidentifierdotAlgorithmIdentifier }, optional : false }, { name : "mGF", embedded : false, tag : "`asn1:\"explicit,tag:1\"`", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_algorithmidentifierdotalgorithmidentifier.__type__godot_internaldotcryptodotx509dotpkixdotPkix_algorithmidentifierdotAlgorithmIdentifier }, optional : false }, { name : "saltLength", embedded : false, tag : "`asn1:\"explicit,tag:2\"`", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "trailerField", embedded : false, tag : "`asn1:\"optional,explicit,tag:3,default:1\"`", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_pssParameters(hash, mGF, saltLength, trailerField);
    }
}
