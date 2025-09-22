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
@:keep @:allow(go._internal.crypto.tls.Tls.T_certificateMsg_asInterface) class T_certificateMsg_static_extension {
    @:keep
    @:tdfield
    static public function _unmarshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg>, _data:go.Slice<go.GoUInt8>):Bool {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1319"
        if (((_data.length) < (7 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1320"
            return false;
        };
        (@:checkr _m ?? throw "null pointer dereference")._raw = _data;
        var _certsLen = ((((_data[(4 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) | ((_data[(5 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (_data[(6 : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1325"
        if ((_data.length : go.GoUInt32) != ((_certsLen + (7u32 : go.GoUInt32) : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1326"
            return false;
        };
        var _numCerts = (0 : go.GoInt);
        var _d = (_data.__slice__((7 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1331"
        while ((_certsLen > (0u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1332"
            if (((_d.length) < (4 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1333"
                return false;
            };
            var _certLen = ((((_d[(0 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) | ((_d[(1 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (_d[(2 : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1336"
            if (((_d.length : go.GoUInt32) < ((3u32 : go.GoUInt32) + _certLen : go.GoUInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1337"
                return false;
            };
            _d = (_d.__slice__(((3u32 : go.GoUInt32) + _certLen : go.GoUInt32)) : go.Slice<go.GoUInt8>);
            _certsLen = (_certsLen - (((3u32 : go.GoUInt32) + _certLen : go.GoUInt32)) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1341"
            _numCerts++;
        };
        (@:checkr _m ?? throw "null pointer dereference")._certificates = (new go.Slice<go.Slice<go.GoUInt8>>((_numCerts : go.GoInt).toBasic(), 0) : go.Slice<go.Slice<go.GoUInt8>>);
        _d = (_data.__slice__((7 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1346"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _numCerts : Bool)) {
                var _certLen = ((((_d[(0 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) | ((_d[(1 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (_d[(2 : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
(@:checkr _m ?? throw "null pointer dereference")._certificates[(_i : go.GoInt)] = (_d.__slice__((3 : go.GoInt), ((3u32 : go.GoUInt32) + _certLen : go.GoUInt32)) : go.Slice<go.GoUInt8>);
_d = (_d.__slice__(((3u32 : go.GoUInt32) + _certLen : go.GoUInt32)) : go.Slice<go.GoUInt8>);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1352"
        return true;
    }
    @:keep
    @:tdfield
    static public function _marshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_certificatemsg.T_certificateMsg> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1284"
        if ((@:checkr _m ?? throw "null pointer dereference")._raw != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1285"
            return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : (null : go.Error) };
        };
        var _i:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1289"
        if ((@:checkr _m ?? throw "null pointer dereference")._certificates != null) for (__3 => _slice in (@:checkr _m ?? throw "null pointer dereference")._certificates) {
            _i = (_i + ((_slice.length)) : go.GoInt);
        };
        var _length = (((3 : go.GoInt) + ((3 : go.GoInt) * ((@:checkr _m ?? throw "null pointer dereference")._certificates.length) : go.GoInt) : go.GoInt) + _i : go.GoInt);
        var _x = (new go.Slice<go.GoUInt8>(((4 : go.GoInt) + _length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        _x[(0 : go.GoInt)] = (11 : go.GoUInt8);
        _x[(1 : go.GoInt)] = ((_length >> (16i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _x[(2 : go.GoInt)] = ((_length >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _x[(3 : go.GoInt)] = (_length : go.GoUInt8);
        var _certificateOctets = (_length - (3 : go.GoInt) : go.GoInt);
        _x[(4 : go.GoInt)] = ((_certificateOctets >> (16i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _x[(5 : go.GoInt)] = ((_certificateOctets >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _x[(6 : go.GoInt)] = (_certificateOctets : go.GoUInt8);
        var _y = (_x.__slice__((7 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1306"
        if ((@:checkr _m ?? throw "null pointer dereference")._certificates != null) for (__4 => _slice in (@:checkr _m ?? throw "null pointer dereference")._certificates) {
            _y[(0 : go.GoInt)] = (((_slice.length) >> (16i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
            _y[(1 : go.GoInt)] = (((_slice.length) >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
            _y[(2 : go.GoInt)] = (_slice.length : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1310"
            (_y.__slice__((3 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_slice);
            _y = (_y.__slice__(((3 : go.GoInt) + (_slice.length) : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        (@:checkr _m ?? throw "null pointer dereference")._raw = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1315"
        return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : (null : go.Error) };
    }
}
