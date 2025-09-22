package go._internal.crypto.tls;
import go._internal.internal.cpu.Cpu;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.fmt.Fmt;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.crypto.rsa.Rsa;
import go._internal.io.Io;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.rc4.Rc4;
import go._internal.crypto.des.Des;
import go._internal.crypto.cipher.Cipher;
import go._internal.crypto.aes.Aes;
import go._internal.crypto.sha1.Sha1;
import go._internal.crypto.hmac.Hmac;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.internal.boring.Boring;
import _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305;
import go._internal.container.list.List;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.bytes.Bytes;
import go._internal.crypto.md5.Md5;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.crypto.sha512.Sha512;
import go._internal.context.Context;
import go._internal.os.Os;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.x509.X509;
import go._internal.runtime.Runtime;
import _internal.golangdotorg.x.crypto.hkdf.Hkdf;
import go._internal.crypto.rand.Rand;
import go._internal.time.Time;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte;
@:keep @:allow(go._internal.crypto.tls.Tls.T_encryptedExtensionsMsg_asInterface) class T_encryptedExtensionsMsg_static_extension {
    @:keep
    @:tdfield
    static public function _unmarshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg>, _data:go.Slice<go.GoUInt8>):Bool {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg> = _m;
        {
            var __tmp__ = ({ _raw : _data } : go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg);
            var x = (_m : go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg);
            x._raw = __tmp__?._raw;
            x._alpnProtocol = __tmp__?._alpnProtocol;
            x._quicTransportParameters = __tmp__?._quicTransportParameters;
            x._earlyData = __tmp__?._earlyData;
        };
        var _s = (_data : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        var _extensions:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L942"
        if (((!_s.skip((4 : go.GoInt)) || !_s.readUint16LengthPrefixed((go.Go.setRef(_extensions, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) : Bool) || !_s.empty() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L944"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L947"
        while (!_extensions.empty()) {
            var _extension:go.GoUInt16 = (0 : go.GoUInt16), _extension__pointer__ = go.Go.pointer(_extension);
            var _extData:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L950"
            if ((!_extensions.readUint16(_extension__pointer__) || !_extensions.readUint16LengthPrefixed((go.Go.setRef(_extData, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L952"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L955"
            {
                final __value__ = _extension;
                if (__value__ == ((16 : go.GoUInt16))) {
                    var _protoList:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L958"
                    if ((!_extData.readUint16LengthPrefixed((go.Go.setRef(_protoList, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) || _protoList.empty() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L959"
                        return false;
                    };
                    var _proto:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L962"
                    if (((!_protoList.readUint8LengthPrefixed((go.Go.setRef(_proto, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) || _proto.empty() : Bool) || !_protoList.empty() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L964"
                        return false;
                    };
                    (@:checkr _m ?? throw "null pointer dereference")._alpnProtocol = (_proto : go.GoString)?.__copy__();
                } else if (__value__ == ((57 : go.GoUInt16))) {
                    (@:checkr _m ?? throw "null pointer dereference")._quicTransportParameters = (new go.Slice<go.GoUInt8>((_extData.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L969"
                    if (!_extData.copyBytes((@:checkr _m ?? throw "null pointer dereference")._quicTransportParameters)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L970"
                        return false;
                    };
                } else if (__value__ == ((42 : go.GoUInt16))) {
                    (@:checkr _m ?? throw "null pointer dereference")._earlyData = true;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L977"
                    continue;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L980"
            if (!_extData.empty()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L981"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L985"
        return true;
    }
    @:keep
    @:tdfield
    static public function _marshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_encryptedextensionsmsg.T_encryptedExtensionsMsg> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L899"
        if ((@:checkr _m ?? throw "null pointer dereference")._raw != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L900"
            return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : (null : go.Error) };
        };
        var _b:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder = ({} : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L904"
        _b.addUint8((8 : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L905"
        _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L906"
            _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L907"
                if ((((@:checkr _m ?? throw "null pointer dereference")._alpnProtocol.length) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L908"
                    _b.addUint16((16 : go.GoUInt16));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L909"
                    _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L910"
                        _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L911"
                            _b.addUint8LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L912"
                                _b.addBytes(((@:checkr _m ?? throw "null pointer dereference")._alpnProtocol : go.Slice<go.GoUInt8>));
                            });
                        });
                    });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L917"
                if ((@:checkr _m ?? throw "null pointer dereference")._quicTransportParameters != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L919"
                    _b.addUint16((57 : go.GoUInt16));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L920"
                    _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L921"
                        _b.addBytes((@:checkr _m ?? throw "null pointer dereference")._quicTransportParameters);
                    });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L924"
                if ((@:checkr _m ?? throw "null pointer dereference")._earlyData) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L926"
                    _b.addUint16((42 : go.GoUInt16));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L927"
                    _b.addUint16((0 : go.GoUInt16));
                };
            });
        });
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = _b.bytes();
            (@:checkr _m ?? throw "null pointer dereference")._raw = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L934"
        return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : _err };
    }
}
