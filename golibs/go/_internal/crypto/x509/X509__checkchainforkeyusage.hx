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
function _checkChainForKeyUsage(_chain:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>, _keyUsages:go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>):Bool {
        var nextCertBreak = false;
        var _usagesRemaining_226:go.GoInt = (0 : go.GoInt);
        var _usage_255:go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage = ((0 : go.GoInt) : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage);
        var _i_249:go.GoInt = (0 : go.GoInt);
        var _cert_239:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = (null : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>);
        var _i_227:go.GoInt = (0 : go.GoInt);
        var _usages_225:go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage> = (null : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>);
        var _iterator_6587471_253:go.GoInt = (0 : go.GoInt);
        var _requestedUsage_252:go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage = ((0 : go.GoInt) : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage);
        var _invalidUsage_248:go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage = -1i64;
        var _usage_247:go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage = ((0 : go.GoInt) : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage);
        var _iterator_6587146_240:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _usages_225 = (new go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>((_keyUsages.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1126"
                    _usages_225.__copyTo__(_keyUsages);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1128"
                    if ((_chain.length) == ((0 : go.GoInt))) {
                        _gotoNext = 6586681i64;
                    } else {
                        _gotoNext = 6586703i64;
                    };
                } else if (__value__ == (6586681i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1129"
                    return false;
                    _gotoNext = 6586703i64;
                } else if (__value__ == (6586703i64)) {
                    _usagesRemaining_226 = (_usages_225.length);
                    _gotoNext = 6586902i64;
                } else if (__value__ == (6586902i64)) {
                    _gotoNext = 6586912i64;
                } else if (__value__ == (6586912i64)) {
                    _i_227 = ((_chain.length) - (1 : go.GoInt) : go.GoInt);
                    nextCertBreak = false;
                    _gotoNext = 6586913i64;
                } else if (__value__ == (6586913i64)) {
                    //"file:///#L0"
                    if (!nextCertBreak && ((_i_227 >= (0 : go.GoInt) : Bool))) {
                        _gotoNext = 6586950i64;
                    } else {
                        _gotoNext = 6587683i64;
                    };
                } else if (__value__ == (6586946i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1139"
                    _i_227--;
                    _gotoNext = 6586913i64;
                } else if (__value__ == (6586950i64)) {
                    _cert_239 = _chain[(_i_227 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1141"
                    if ((((@:checkr _cert_239 ?? throw "null pointer dereference").extKeyUsage.length == (0 : go.GoInt)) && ((@:checkr _cert_239 ?? throw "null pointer dereference").unknownExtKeyUsage.length == (0 : go.GoInt)) : Bool)) {
                        _gotoNext = 6587040i64;
                    } else {
                        _gotoNext = 6587130i64;
                    };
                } else if (__value__ == (6587040i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1139"
                    _i_227--;
                    _gotoNext = 6586913i64;
                } else if (__value__ == (6587130i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1146"
                    if ((0i64 : go.GoInt) < ((@:checkr _cert_239 ?? throw "null pointer dereference").extKeyUsage.length)) {
                        _gotoNext = 6587288i64;
                    } else {
                        _gotoNext = 6587294i64;
                    };
                } else if (__value__ == (6587134i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1146"
                    _iterator_6587146_240++;
                    _gotoNext = 6587289i64;
                } else if (__value__ == (6587169i64)) {
                    _usage_247 = (@:checkr _cert_239 ?? throw "null pointer dereference").extKeyUsage[(_iterator_6587146_240 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1147"
                    if (_usage_247 == ((0 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage))) {
                        _gotoNext = 6587201i64;
                    } else {
                        _gotoNext = 6587134i64;
                    };
                } else if (__value__ == (6587201i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1139"
                    _i_227--;
                    _gotoNext = 6586913i64;
                } else if (__value__ == (6587288i64)) {
                    _gotoNext = 6587288i64;
                    {
                        final __tmp__0 = 0i64;
                        final __tmp__1 = (@:checkr _cert_239 ?? throw "null pointer dereference").extKeyUsage[(0i64 : go.GoInt)];
                        _iterator_6587146_240 = @:binopAssign __tmp__0;
                        _usage_247 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 6587289i64;
                } else if (__value__ == (6587289i64)) {
                    //"file:///#L0"
                    if (_iterator_6587146_240 < ((@:checkr _cert_239 ?? throw "null pointer dereference").extKeyUsage.length)) {
                        _gotoNext = 6587169i64;
                    } else {
                        _gotoNext = 6587294i64;
                    };
                } else if (__value__ == (6587294i64)) {
                    _gotoNext = 6587332i64;
                } else if (__value__ == (6587332i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1156"
                    if ((0i64 : go.GoInt) < (_usages_225.length)) {
                        _gotoNext = 6587675i64;
                    } else {
                        _gotoNext = 6586946i64;
                    };
                } else if (__value__ == (6587358i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1156"
                    _i_249++;
                    _gotoNext = 6587676i64;
                } else if (__value__ == (6587392i64)) {
                    _requestedUsage_252 = _usages_225[(_i_249 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1157"
                    if (_requestedUsage_252 == ((-1 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage))) {
                        _gotoNext = 6587431i64;
                    } else {
                        _gotoNext = 6587455i64;
                    };
                } else if (__value__ == (6587431i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1156"
                    _i_249++;
                    _gotoNext = 6587676i64;
                } else if (__value__ == (6587455i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1161"
                    if ((0i64 : go.GoInt) < ((@:checkr _cert_239 ?? throw "null pointer dereference").extKeyUsage.length)) {
                        _gotoNext = 6587570i64;
                    } else {
                        _gotoNext = 6587577i64;
                    };
                } else if (__value__ == (6587459i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1161"
                    _iterator_6587471_253++;
                    _gotoNext = 6587571i64;
                } else if (__value__ == (6587494i64)) {
                    _usage_255 = (@:checkr _cert_239 ?? throw "null pointer dereference").extKeyUsage[(_iterator_6587471_253 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1162"
                    if (_requestedUsage_252 == (_usage_255)) {
                        _gotoNext = 6587527i64;
                    } else {
                        _gotoNext = 6587459i64;
                    };
                } else if (__value__ == (6587527i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1156"
                    _i_249++;
                    _gotoNext = 6587676i64;
                } else if (__value__ == (6587570i64)) {
                    _gotoNext = 6587570i64;
                    {
                        final __tmp__0 = 0i64;
                        final __tmp__1 = (@:checkr _cert_239 ?? throw "null pointer dereference").extKeyUsage[(0i64 : go.GoInt)];
                        _iterator_6587471_253 = @:binopAssign __tmp__0;
                        _usage_255 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 6587571i64;
                } else if (__value__ == (6587571i64)) {
                    //"file:///#L0"
                    if (_iterator_6587471_253 < ((@:checkr _cert_239 ?? throw "null pointer dereference").extKeyUsage.length)) {
                        _gotoNext = 6587494i64;
                    } else {
                        _gotoNext = 6587577i64;
                    };
                } else if (__value__ == (6587577i64)) {
                    _usages_225[(_i_249 : go.GoInt)] = (-1 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1168"
                    _usagesRemaining_226--;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1169"
                    if (_usagesRemaining_226 == ((0 : go.GoInt))) {
                        _gotoNext = 6587650i64;
                    } else {
                        _gotoNext = 6587358i64;
                    };
                } else if (__value__ == (6587650i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1170"
                    return false;
                    _gotoNext = 6587358i64;
                } else if (__value__ == (6587675i64)) {
                    _gotoNext = 6587675i64;
                    {
                        final __tmp__0 = 0i64;
                        final __tmp__1 = _usages_225[(0i64 : go.GoInt)];
                        _i_249 = @:binopAssign __tmp__0;
                        _requestedUsage_252 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 6587676i64;
                } else if (__value__ == (6587676i64)) {
                    //"file:///#L0"
                    if (_i_249 < (_usages_225.length)) {
                        _gotoNext = 6587392i64;
                    } else {
                        _gotoNext = 6586946i64;
                    };
                } else if (__value__ == (6587683i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1175"
                    return true;
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
