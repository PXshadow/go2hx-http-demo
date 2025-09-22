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
@:structInit @:using(go._internal.crypto.x509.X509_t_ecprivatekey_static_extension.T_ecPrivateKey_static_extension) @:using(go._internal.crypto.x509.X509_t_ecprivatekey_static_extension.T_ecPrivateKey_static_extension) class T_ecPrivateKey {
    public var version : go.GoInt = 0;
    public var privateKey : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    @:tag("`asn1:\"optional,explicit,tag:0\"`")
    public var namedCurveOID : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
    @:tag("`asn1:\"optional,explicit,tag:1\"`")
    public var publicKey : go._internal.encoding.asn1.Asn1_bitstring.BitString = ({} : go._internal.encoding.asn1.Asn1_bitstring.BitString);
    public function new(?version:go.GoInt, ?privateKey:go.Slice<go.GoUInt8>, ?namedCurveOID:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier, ?publicKey:go._internal.encoding.asn1.Asn1_bitstring.BitString) {
        if (version != null) this.version = version;
        if (privateKey != null) this.privateKey = privateKey;
        if (namedCurveOID != null) this.namedCurveOID = namedCurveOID;
        if (publicKey != null) this.publicKey = publicKey;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "version", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "privateKey", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "namedCurveOID", embedded : false, tag : "`asn1:\"optional,explicit,tag:0\"`", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }, optional : false }, { name : "publicKey", embedded : false, tag : "`asn1:\"optional,explicit,tag:1\"`", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString }, optional : false }])));
    public function __copy__() {
        return new T_ecPrivateKey(version, privateKey, namedCurveOID, publicKey);
    }
}
