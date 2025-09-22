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
@:structInit @:using(go._internal.crypto.x509.X509_t__parsecsrextensions___localname___pkcs10attribute_63210_static_extension.T__parseCSRExtensions___localname___pkcs10Attribute_63210_static_extension) @:using(go._internal.crypto.x509.X509_t__parsecsrextensions___localname___pkcs10attribute_63210_static_extension.T__parseCSRExtensions___localname___pkcs10Attribute_63210_static_extension) class T__parseCSRExtensions___localname___pkcs10Attribute_63210 {
    public var id : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
    @:tag("`asn1:\"set\"`")
    public var values : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue> = (null : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>);
    public function new(?id:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier, ?values:go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>) {
        if (id != null) this.id = id;
        if (values != null) this.values = values;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "id", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }, optional : false }, { name : "values", embedded : false, tag : "`asn1:\"set\"`", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue }) }, optional : false }])));
    public function __copy__() {
        return new T__parseCSRExtensions___localname___pkcs10Attribute_63210(id, values);
    }
}
