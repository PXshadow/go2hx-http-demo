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
function _newRawAttributes(_attributes:go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset.AttributeTypeAndValueSET>):{ var _0 : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>; var _1 : go.Error; } {
        var _rawAttributes:go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue> = (null : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>);
        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(_attributes, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_attributetypeandvaluesetdotattributetypeandvalueset.__type__godot_internaldotcryptodotx509dotpkixdotPkix_attributetypeandvaluesetdotAttributeTypeAndValueSET })))), _b:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1845"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1846"
            return { _0 : (null : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>), _1 : _err };
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_b, new go.AnyInterface((go.Go.setRef(_rawAttributes, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue }) })) : go.Ref<go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue }) })))), _rest:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1849"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1850"
            return { _0 : (null : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1852"
        if ((_rest.length) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1853"
            return { _0 : (null : go.Slice<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>), _1 : go._internal.errors.Errors_new_.new_(("x509: failed to unmarshal raw CSR Attributes" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1855"
        return { _0 : _rawAttributes, _1 : (null : go.Error) };
    }
