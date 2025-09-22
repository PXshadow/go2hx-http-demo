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
@:keep @:allow(go._internal.crypto.tls.Tls.T_newSessionTicketMsg_asInterface) class T_newSessionTicketMsg_static_extension {
    @:keep
    @:tdfield
    static public function _unmarshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsg.T_newSessionTicketMsg>, _data:go.Slice<go.GoUInt8>):Bool {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsg.T_newSessionTicketMsg> = _m;
        (@:checkr _m ?? throw "null pointer dereference")._raw = _data;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1860"
        if (((_data.length) < (10 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1861"
            return false;
        };
        var _length = ((((_data[(1 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) | ((_data[(2 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (_data[(3 : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1865"
        if (((_data.length : go.GoUInt32) - (4u32 : go.GoUInt32) : go.GoUInt32) != (_length)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1866"
            return false;
        };
        var _ticketLen = (((_data[(8 : go.GoInt)] : go.GoInt) << (8i64 : go.GoUInt64) : go.GoInt) + (_data[(9 : go.GoInt)] : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1870"
        if (((_data.length) - (10 : go.GoInt) : go.GoInt) != (_ticketLen)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1871"
            return false;
        };
        (@:checkr _m ?? throw "null pointer dereference")._ticket = (_data.__slice__((10 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1876"
        return true;
    }
    @:keep
    @:tdfield
    static public function _marshal( _m:go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsg.T_newSessionTicketMsg>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _m:go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsg.T_newSessionTicketMsg> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1836"
        if ((@:checkr _m ?? throw "null pointer dereference")._raw != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1837"
            return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : (null : go.Error) };
        };
        var _ticketLen = ((@:checkr _m ?? throw "null pointer dereference")._ticket.length : go.GoInt);
        var _length = ((6 : go.GoInt) + _ticketLen : go.GoInt);
        var _x = (new go.Slice<go.GoUInt8>(((4 : go.GoInt) + _length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        _x[(0 : go.GoInt)] = (4 : go.GoUInt8);
        _x[(1 : go.GoInt)] = ((_length >> (16i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _x[(2 : go.GoInt)] = ((_length >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _x[(3 : go.GoInt)] = (_length : go.GoUInt8);
        _x[(8 : go.GoInt)] = ((_ticketLen >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _x[(9 : go.GoInt)] = (_ticketLen : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1850"
        (_x.__slice__((10 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__((@:checkr _m ?? throw "null pointer dereference")._ticket);
        (@:checkr _m ?? throw "null pointer dereference")._raw = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_messages.go#L1854"
        return { _0 : (@:checkr _m ?? throw "null pointer dereference")._raw, _1 : (null : go.Error) };
    }
}
