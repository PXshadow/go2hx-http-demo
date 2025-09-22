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
function parsePKIXPublicKey(_derBytes:go.Slice<go.GoUInt8>):{ var _0 : go.AnyInterface; var _1 : go.Error; } {
        var _pub = (null : go.AnyInterface), _err = (null : go.Error);
        var _pki:go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo = ({} : go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L73"
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_derBytes, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_pki, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_publickeyinfodott_publickeyinfo.__type__godot_internaldotcryptodotx509dotX509_t_publickeyinfodotT_publicKeyInfo })) : go.Ref<go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_publickeyinfodott_publickeyinfo.__type__godot_internaldotcryptodotx509dotX509_t_publickeyinfodotT_publicKeyInfo), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_publickeyinfodott_publickeyinfo.__type__godot_internaldotcryptodotx509dotX509_t_publickeyinfodotT_publicKeyInfo })))), _rest:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L74"
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_derBytes, new go.AnyInterface(go.Go.asInterface((go.Go.setRef((new go._internal.crypto.x509.X509_t_pkcs1publickey.T_pkcs1PublicKey() : go._internal.crypto.x509.X509_t_pkcs1publickey.T_pkcs1PublicKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1publickeydott_pkcs1publickey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1publickeydotT_pkcs1PublicKey })) : go.Ref<go._internal.crypto.x509.X509_t_pkcs1publickey.T_pkcs1PublicKey>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1publickeydott_pkcs1publickey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1publickeydotT_pkcs1PublicKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1publickeydott_pkcs1publickey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1publickeydotT_pkcs1PublicKey })))), __1:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L75"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: failed to parse public key (use ParsePKCS1PublicKey instead for this key format)" : go.GoString)) };
                            _pub = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L77"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : _err };
                    _pub = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            } else if ((_rest.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L79"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: trailing data after ASN.1 of public-key" : go.GoString)) };
                    _pub = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L81"
        return ({
            @:explicitConversion final __tmp__ = go._internal.crypto.x509.X509__parsepublickey._parsePublicKey((go.Go.setRef(_pki, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_publickeyinfodott_publickeyinfo.__type__godot_internaldotcryptodotx509dotX509_t_publickeyinfodotT_publicKeyInfo })) : go.Ref<go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo>));
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
