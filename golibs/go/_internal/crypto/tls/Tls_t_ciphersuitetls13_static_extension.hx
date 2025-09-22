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
@:keep @:allow(go._internal.crypto.tls.Tls.T_cipherSuiteTLS13_asInterface) class T_cipherSuiteTLS13_static_extension {
    @:keep
    @:tdfield
    static public function _exportKeyingMaterial( _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13>, _masterSecret:go.Slice<go.GoUInt8>, _transcript:go._internal.hash.Hash_hash.Hash):(go.GoString, go.Slice<go.GoUInt8>, go.GoInt) -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13> = _c;
        var _expMasterSecret = _c._deriveSecret(_masterSecret, ("exp master" : go.GoString), _transcript);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L112"
        return function(_label:go.GoString, _context:go.Slice<go.GoUInt8>, _length:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
            var _secret = _c._deriveSecret(_expMasterSecret, _label?.__copy__(), (null : go._internal.hash.Hash_hash.Hash));
            var _h = ((@:checkr _c ?? throw "null pointer dereference")._hash.new_() : go._internal.hash.Hash_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L115"
            _h.write(_context);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L116"
            return { _0 : _c._expandLabel(_secret, ("exporter" : go.GoString), _h.sum((null : go.Slice<go.GoUInt8>)), _length), _1 : (null : go.Error) };
        };
    }
    @:keep
    @:tdfield
    static public function _finishedHash( _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13>, _baseKey:go.Slice<go.GoUInt8>, _transcript:go._internal.hash.Hash_hash.Hash):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13> = _c;
        var _finishedKey = _c._expandLabel(_baseKey, ("finished" : go.GoString), (null : go.Slice<go.GoUInt8>), (@:checkr _c ?? throw "null pointer dereference")._hash.size());
        var _verifyData = (go._internal.crypto.hmac.Hmac_new_.new_((@:checkr _c ?? throw "null pointer dereference")._hash.new_, _finishedKey) : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L104"
        _verifyData.write(_transcript.sum((null : go.Slice<go.GoUInt8>)));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L105"
        return _verifyData.sum((null : go.Slice<go.GoUInt8>));
    }
    @:keep
    @:tdfield
    static public function _trafficKey( _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13>, _trafficSecret:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Slice<go.GoUInt8>; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13> = _c;
        var _key = (null : go.Slice<go.GoUInt8>), _iv = (null : go.Slice<go.GoUInt8>);
        _key = _c._expandLabel(_trafficSecret, ("key" : go.GoString), (null : go.Slice<go.GoUInt8>), (@:checkr _c ?? throw "null pointer dereference")._keyLen);
        _iv = _c._expandLabel(_trafficSecret, ("iv" : go.GoString), (null : go.Slice<go.GoUInt8>), (12 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L95"
        return { _0 : _key, _1 : _iv };
    }
    @:keep
    @:tdfield
    static public function _nextTrafficSecret( _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13>, _trafficSecret:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L88"
        return _c._expandLabel(_trafficSecret, ("traffic upd" : go.GoString), (null : go.Slice<go.GoUInt8>), (@:checkr _c ?? throw "null pointer dereference")._hash.size());
    }
    @:keep
    @:tdfield
    static public function _extract( _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13>, _newSecret:go.Slice<go.GoUInt8>, _currentSecret:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L79"
        if (_newSecret == null) {
            _newSecret = (new go.Slice<go.GoUInt8>(((@:checkr _c ?? throw "null pointer dereference")._hash.size() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L82"
        return _internal.golangdotorg.x.crypto.hkdf.Hkdf_extract.extract((@:checkr _c ?? throw "null pointer dereference")._hash.new_, _newSecret, _currentSecret);
    }
    @:keep
    @:tdfield
    static public function _deriveSecret( _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13>, _secret:go.Slice<go.GoUInt8>, _label:go.GoString, _transcript:go._internal.hash.Hash_hash.Hash):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L71"
        if (_transcript == null) {
            _transcript = (@:checkr _c ?? throw "null pointer dereference")._hash.new_();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L74"
        return _c._expandLabel(_secret, _label?.__copy__(), _transcript.sum((null : go.Slice<go.GoUInt8>)), (@:checkr _c ?? throw "null pointer dereference")._hash.size());
    }
    @:keep
    @:tdfield
    static public function _expandLabel( _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13>, _secret:go.Slice<go.GoUInt8>, _label:go.GoString, _context:go.Slice<go.GoUInt8>, _length:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13> = _c;
        var _hkdfLabel:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder = ({} : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L37"
        _hkdfLabel.addUint16((_length : go.GoUInt16));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L38"
        _hkdfLabel.addUint8LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L39"
            _b.addBytes(((("tls13 " : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L40"
            _b.addBytes((_label : go.Slice<go.GoUInt8>));
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L42"
        _hkdfLabel.addUint8LengthPrefixed(function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L43"
            _b.addBytes(_context);
        });
        var __tmp__ = _hkdfLabel.bytes(), _hkdfLabelBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L46"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L59"
            throw ({
                final __t__ = go._internal.fmt.Fmt_errorf.errorf(("failed to construct HKDF label: %s" : go.GoString), ({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }));
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        var _out = (new go.Slice<go.GoUInt8>((_length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var __tmp__ = _internal.golangdotorg.x.crypto.hkdf.Hkdf_expand.expand((@:checkr _c ?? throw "null pointer dereference")._hash.new_, _secret, _hkdfLabelBytes).read(_out), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L63"
        if (((_err != null) || (_n != _length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L64"
            throw new go.AnyInterface(("tls: HKDF-Expand-Label invocation failed unexpectedly" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L66"
        return _out;
    }
}
