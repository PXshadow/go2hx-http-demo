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
@:keep @:allow(go._internal.crypto.tls.Tls.T_serverHelloMsg_asInterface) class T_serverHelloMsg_static_extension {
    @:keep
    @:tdfield
    static public function _unmarshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>, _data:go.Slice<go.GoUInt8>):Bool {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg> = _m;
        {
            var __tmp__ = ({ _raw : _data } : go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg);
            var x = (_m : go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg);
            x._raw = __tmp__?._raw;
            x._vers = __tmp__?._vers;
            x._random = __tmp__?._random;
            x._sessionId = __tmp__?._sessionId;
            x._cipherSuite = __tmp__?._cipherSuite;
            x._compressionMethod = __tmp__?._compressionMethod;
            x._ocspStapling = __tmp__?._ocspStapling;
            x._ticketSupported = __tmp__?._ticketSupported;
            x._secureRenegotiationSupported = __tmp__?._secureRenegotiationSupported;
            x._secureRenegotiation = __tmp__?._secureRenegotiation;
            x._extendedMasterSecret = __tmp__?._extendedMasterSecret;
            x._alpnProtocol = __tmp__?._alpnProtocol;
            x._scts = __tmp__?._scts;
            x._supportedVersion = __tmp__?._supportedVersion;
            x._serverShare = __tmp__?._serverShare;
            x._selectedIdentityPresent = __tmp__?._selectedIdentityPresent;
            x._selectedIdentity = __tmp__?._selectedIdentity;
            x._supportedPoints = __tmp__?._supportedPoints;
            x._cookie = __tmp__?._cookie;
            x._selectedGroup = __tmp__?._selectedGroup;
        };
        var _s = (_data : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L777"
        if ((((((!_s.skip((4 : go.GoInt)) || !_s.readUint16(go.Go.pointer((@:checkr _m ?? throw "null pointer dereference")._vers)) : Bool) || !_s.readBytes((go.Go.setRef((@:checkr _m ?? throw "null pointer dereference")._random, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>), (32 : go.GoInt)) : Bool) || !go._internal.crypto.tls.Tls__readuint8lengthprefixed._readUint8LengthPrefixed((go.Go.setRef(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef((@:checkr _m ?? throw "null pointer dereference")._sessionId, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>)) : Bool) || !_s.readUint16(go.Go.pointer((@:checkr _m ?? throw "null pointer dereference")._cipherSuite)) : Bool) || !_s.readUint8(go.Go.pointer((@:checkr _m ?? throw "null pointer dereference")._compressionMethod)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L782"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L785"
        if (_s.empty()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L787"
            return true;
        };
        var _extensions:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L791"
        if ((!_s.readUint16LengthPrefixed((go.Go.setRef(_extensions, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) || !_s.empty() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L792"
            return false;
        };
        var _seenExts = (({
            final x = new go.GoMap.GoIntMap<Bool>();
            x.__defaultValue__ = () -> false;
            {};
            x;
        } : go.GoMap<go.GoUInt16, Bool>) : go.GoMap<go.GoUInt16, Bool>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L796"
        while (!_extensions.empty()) {
            var _extension:go.GoUInt16 = (0 : go.GoUInt16), _extension__pointer__ = go.Go.pointer(_extension);
            var _extData:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L799"
            if ((!_extensions.readUint16(_extension__pointer__) || !_extensions.readUint16LengthPrefixed((go.Go.setRef(_extData, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L801"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L804"
            if ((_seenExts[_extension] ?? false)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L805"
                return false;
            };
            _seenExts[_extension] = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L809"
            {
                final __value__ = _extension;
                if (__value__ == ((5 : go.GoUInt16))) {
                    (@:checkr _m ?? throw "null pointer dereference")._ocspStapling = true;
                } else if (__value__ == ((35 : go.GoUInt16))) {
                    (@:checkr _m ?? throw "null pointer dereference")._ticketSupported = true;
                } else if (__value__ == ((65281 : go.GoUInt16))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L815"
                    if (!go._internal.crypto.tls.Tls__readuint8lengthprefixed._readUint8LengthPrefixed((go.Go.setRef(_extData, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef((@:checkr _m ?? throw "null pointer dereference")._secureRenegotiation, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L816"
                        return false;
                    };
                    (@:checkr _m ?? throw "null pointer dereference")._secureRenegotiationSupported = true;
                } else if (__value__ == ((23 : go.GoUInt16))) {
                    (@:checkr _m ?? throw "null pointer dereference")._extendedMasterSecret = true;
                } else if (__value__ == ((16 : go.GoUInt16))) {
                    var _protoList:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L823"
                    if ((!_extData.readUint16LengthPrefixed((go.Go.setRef(_protoList, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) || _protoList.empty() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L824"
                        return false;
                    };
                    var _proto:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L827"
                    if (((!_protoList.readUint8LengthPrefixed((go.Go.setRef(_proto, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) || _proto.empty() : Bool) || !_protoList.empty() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L829"
                        return false;
                    };
                    (@:checkr _m ?? throw "null pointer dereference")._alpnProtocol = (_proto : go.GoString)?.__copy__();
                } else if (__value__ == ((18 : go.GoUInt16))) {
                    var _sctList:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_ = (new _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_(0, 0) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L834"
                    if ((!_extData.readUint16LengthPrefixed((go.Go.setRef(_sctList, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>)) || _sctList.empty() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L835"
                        return false;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L837"
                    while (!_sctList.empty()) {
                        var _sct:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L839"
                        if ((!go._internal.crypto.tls.Tls__readuint16lengthprefixed._readUint16LengthPrefixed((go.Go.setRef(_sctList, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef(_sct, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>)) || (_sct.length == (0 : go.GoInt)) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L841"
                            return false;
                        };
                        (@:checkr _m ?? throw "null pointer dereference")._scts = ((@:checkr _m ?? throw "null pointer dereference")._scts.__append__(_sct) : go.Slice<go.Slice<go.GoUInt8>>);
                    };
                } else if (__value__ == ((43 : go.GoUInt16))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L846"
                    if (!_extData.readUint16(go.Go.pointer((@:checkr _m ?? throw "null pointer dereference")._supportedVersion))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L847"
                        return false;
                    };
                } else if (__value__ == ((44 : go.GoUInt16))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L850"
                    if ((!go._internal.crypto.tls.Tls__readuint16lengthprefixed._readUint16LengthPrefixed((go.Go.setRef(_extData, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef((@:checkr _m ?? throw "null pointer dereference")._cookie, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>)) || ((@:checkr _m ?? throw "null pointer dereference")._cookie.length == (0 : go.GoInt)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L852"
                        return false;
                    };
                } else if (__value__ == ((51 : go.GoUInt16))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L857"
                    if ((_extData.length) == ((2 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L858"
                        if (!_extData.readUint16(new go.Pointer<go.GoUInt16>(() -> (go.Go.pointer((@:checkr _m ?? throw "null pointer dereference")._selectedGroup).value : go.GoUInt16), v -> (go.Go.pointer((@:checkr _m ?? throw "null pointer dereference")._selectedGroup).value = (v : go._internal.crypto.tls.Tls_curveid.CurveID) : go.GoUInt16)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L859"
                            return false;
                        };
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L862"
                        if ((!_extData.readUint16(new go.Pointer<go.GoUInt16>(() -> (go.Go.pointer((@:checkr _m ?? throw "null pointer dereference")._serverShare._group).value : go.GoUInt16), v -> (go.Go.pointer((@:checkr _m ?? throw "null pointer dereference")._serverShare._group).value = (v : go._internal.crypto.tls.Tls_curveid.CurveID) : go.GoUInt16))) || !go._internal.crypto.tls.Tls__readuint16lengthprefixed._readUint16LengthPrefixed((go.Go.setRef(_extData, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef((@:checkr _m ?? throw "null pointer dereference")._serverShare._data, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>)) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L864"
                            return false;
                        };
                    };
                } else if (__value__ == ((41 : go.GoUInt16))) {
                    (@:checkr _m ?? throw "null pointer dereference")._selectedIdentityPresent = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L869"
                    if (!_extData.readUint16(go.Go.pointer((@:checkr _m ?? throw "null pointer dereference")._selectedIdentity))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L870"
                        return false;
                    };
                } else if (__value__ == ((11 : go.GoUInt16))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L874"
                    if ((!go._internal.crypto.tls.Tls__readuint8lengthprefixed._readUint8LengthPrefixed((go.Go.setRef(_extData, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (go.Go.setRef((@:checkr _m ?? throw "null pointer dereference")._supportedPoints, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>)) || ((@:checkr _m ?? throw "null pointer dereference")._supportedPoints.length == (0 : go.GoInt)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L876"
                        return false;
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L880"
                    continue;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L883"
            if (!_extData.empty()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L884"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L888"
        return true;
    }
    @:keep
    @:tdfield
    static public function _marshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L654"
        if ((@:checkr _m ?? throw "null pointer dereference")._raw != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L655"
            return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : (null : go.Error) };
        };
        var _exts:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder = ({} : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L659"
        if ((@:checkr _m ?? throw "null pointer dereference")._ocspStapling) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L660"
            _exts.addUint16((5 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L661"
            _exts.addUint16((0 : go.GoUInt16));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L663"
        if ((@:checkr _m ?? throw "null pointer dereference")._ticketSupported) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L664"
            _exts.addUint16((35 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L665"
            _exts.addUint16((0 : go.GoUInt16));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L667"
        if ((@:checkr _m ?? throw "null pointer dereference")._secureRenegotiationSupported) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L668"
            _exts.addUint16((65281 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L669"
            _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L670"
                _exts.addUint8LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L671"
                    _exts.addBytes((@:checkr _m ?? throw "null pointer dereference")._secureRenegotiation);
                });
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L675"
        if ((@:checkr _m ?? throw "null pointer dereference")._extendedMasterSecret) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L676"
            _exts.addUint16((23 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L677"
            _exts.addUint16((0 : go.GoUInt16));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L679"
        if ((((@:checkr _m ?? throw "null pointer dereference")._alpnProtocol.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L680"
            _exts.addUint16((16 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L681"
            _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L682"
                _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L683"
                    _exts.addUint8LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L684"
                        _exts.addBytes(((@:checkr _m ?? throw "null pointer dereference")._alpnProtocol : go.Slice<go.GoUInt8>));
                    });
                });
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L689"
        if ((((@:checkr _m ?? throw "null pointer dereference")._scts.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L690"
            _exts.addUint16((18 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L691"
            _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L692"
                _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L693"
                    if ((@:checkr _m ?? throw "null pointer dereference")._scts != null) for (__3 => _sct in (@:checkr _m ?? throw "null pointer dereference")._scts) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L694"
                        _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L695"
                            _exts.addBytes(_sct);
                        });
                    };
                });
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L701"
        if ((@:checkr _m ?? throw "null pointer dereference")._supportedVersion != ((0 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L702"
            _exts.addUint16((43 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L703"
            _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L704"
                _exts.addUint16((@:checkr _m ?? throw "null pointer dereference")._supportedVersion);
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L707"
        if ((@:checkr _m ?? throw "null pointer dereference")._serverShare._group != ((0 : go._internal.crypto.tls.Tls_curveid.CurveID))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L708"
            _exts.addUint16((51 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L709"
            _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L710"
                _exts.addUint16(((@:checkr _m ?? throw "null pointer dereference")._serverShare._group : go.GoUInt16));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L711"
                _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L712"
                    _exts.addBytes((@:checkr _m ?? throw "null pointer dereference")._serverShare._data);
                });
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L716"
        if ((@:checkr _m ?? throw "null pointer dereference")._selectedIdentityPresent) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L717"
            _exts.addUint16((41 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L718"
            _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L719"
                _exts.addUint16((@:checkr _m ?? throw "null pointer dereference")._selectedIdentity);
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L723"
        if ((((@:checkr _m ?? throw "null pointer dereference")._cookie.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L724"
            _exts.addUint16((44 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L725"
            _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L726"
                _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L727"
                    _exts.addBytes((@:checkr _m ?? throw "null pointer dereference")._cookie);
                });
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L731"
        if ((@:checkr _m ?? throw "null pointer dereference")._selectedGroup != ((0 : go._internal.crypto.tls.Tls_curveid.CurveID))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L732"
            _exts.addUint16((51 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L733"
            _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L734"
                _exts.addUint16(((@:checkr _m ?? throw "null pointer dereference")._selectedGroup : go.GoUInt16));
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L737"
        if ((((@:checkr _m ?? throw "null pointer dereference")._supportedPoints.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L738"
            _exts.addUint16((11 : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L739"
            _exts.addUint16LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L740"
                _exts.addUint8LengthPrefixed(function(_exts:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L741"
                    _exts.addBytes((@:checkr _m ?? throw "null pointer dereference")._supportedPoints);
                });
            });
        };
        var __tmp__ = _exts.bytes(), _extBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L747"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L748"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var _b:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder = ({} : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L752"
        _b.addUint8((2 : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L753"
        _b.addUint24LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L754"
            _b.addUint16((@:checkr _m ?? throw "null pointer dereference")._vers);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L755"
            go._internal.crypto.tls.Tls__addbyteswithlength._addBytesWithLength(_b, (@:checkr _m ?? throw "null pointer dereference")._random, (32 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L756"
            _b.addUint8LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L757"
                _b.addBytes((@:checkr _m ?? throw "null pointer dereference")._sessionId);
            });
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L759"
            _b.addUint16((@:checkr _m ?? throw "null pointer dereference")._cipherSuite);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L760"
            _b.addUint8((@:checkr _m ?? throw "null pointer dereference")._compressionMethod);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L762"
            if (((_extBytes.length) > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L763"
                _b.addUint16LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L764"
                    _b.addBytes(_extBytes);
                });
            };
        });
        {
            var __tmp__ = _b.bytes();
            (@:checkr _m ?? throw "null pointer dereference")._raw = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L770"
        return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : _err };
    }
}
