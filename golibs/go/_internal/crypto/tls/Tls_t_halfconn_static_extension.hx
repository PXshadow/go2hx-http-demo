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
@:keep @:allow(go._internal.crypto.tls.Tls.T_halfConn_asInterface) class T_halfConn_static_extension {
    @:keep
    @:tdfield
    static public function _encrypt( _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn>, _record:go.Slice<go.GoUInt8>, _payload:go.Slice<go.GoUInt8>, _rand:go._internal.io.Io_reader.Reader):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn> = _hc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L479"
        if (({
            final value = (@:checkr _hc ?? throw "null pointer dereference")._cipher;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L480"
            return { _0 : (_record.__append__(...(_payload : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
        };
        var _explicitNonce:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L484"
        {
            var _explicitNonceLen = (_hc._explicitNonceLen() : go.GoInt);
            if ((_explicitNonceLen > (0 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__sliceforappend._sliceForAppend(_record, _explicitNonceLen);
                    _record = @:tmpset0 __tmp__._0;
                    _explicitNonce = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L486"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert((@:checkr _hc ?? throw "null pointer dereference")._cipher, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_cbcmodedott_cbcmode.__type__godot_internaldotcryptodottlsdotTls_t_cbcmodedotT_cbcMode) : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode), _1 : false };
                    }, __3 = __tmp__._0, _isCBC = __tmp__._1;
                    if ((!_isCBC && (_explicitNonceLen < (16 : go.GoInt) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L496"
                        _explicitNonce.__copyTo__(((@:checkr _hc ?? throw "null pointer dereference")._seq.__slice__(0) : go.Slice<go.GoUInt8>));
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L498"
                        {
                            var __tmp__ = go._internal.io.Io_readfull.readFull(_rand, _explicitNonce), __4:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L499"
                                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                            };
                        };
                    };
                };
            };
        };
        var _dst:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L505"
        {
            final __type__ = (@:checkr _hc ?? throw "null pointer dereference")._cipher;
            if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_streamdotstream.__type__godot_internaldotcryptodotcipherdotCipher_streamdotStream)) {
                var _c:go._internal.crypto.cipher.Cipher_stream.Stream = __type__ == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__.__underlying__() == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__ == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__.__underlying__().value;
                var _mac = go._internal.crypto.tls.Tls__tls10mac._tls10MAC((@:checkr _hc ?? throw "null pointer dereference")._mac, ((@:checkr _hc ?? throw "null pointer dereference")._scratchBuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), ((@:checkr _hc ?? throw "null pointer dereference")._seq.__slice__(0) : go.Slice<go.GoUInt8>), (_record.__slice__(0, (5 : go.GoInt)) : go.Slice<go.GoUInt8>), _payload, (null : go.Slice<go.GoUInt8>));
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__sliceforappend._sliceForAppend(_record, ((_payload.length) + (_mac.length) : go.GoInt));
                    _record = @:tmpset0 __tmp__._0;
                    _dst = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L509"
                _c.xORKeyStream((_dst.__slice__(0, (_payload.length)) : go.Slice<go.GoUInt8>), _payload);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L510"
                _c.xORKeyStream((_dst.__slice__((_payload.length)) : go.Slice<go.GoUInt8>), _mac);
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_aeaddott_aead.__type__godot_internaldotcryptodottlsdotTls_t_aeaddotT_aead)) {
                var _c:go._internal.crypto.tls.Tls_t_aead.T_aead = __type__ == null ? (null : go._internal.crypto.tls.Tls_t_aead.T_aead) : __type__.__underlying__() == null ? (null : go._internal.crypto.tls.Tls_t_aead.T_aead) : __type__ == null ? (null : go._internal.crypto.tls.Tls_t_aead.T_aead) : __type__.__underlying__().value;
                var _nonce = _explicitNonce;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L513"
                if ((_nonce.length) == ((0 : go.GoInt))) {
                    _nonce = ((@:checkr _hc ?? throw "null pointer dereference")._seq.__slice__(0) : go.Slice<go.GoUInt8>);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L517"
                if ((@:checkr _hc ?? throw "null pointer dereference")._version == ((772 : go.GoUInt16))) {
                    _record = (_record.__append__(...(_payload : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _record = (_record.__append__(_record[(0 : go.GoInt)]) : go.Slice<go.GoUInt8>);
                    _record[(0 : go.GoInt)] = ((23 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType) : go.GoUInt8);
                    var _n = (((_payload.length) + (1 : go.GoInt) : go.GoInt) + _c.overhead() : go.GoInt);
                    _record[(3 : go.GoInt)] = ((_n >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
                    _record[(4 : go.GoInt)] = (_n : go.GoUInt8);
                    _record = _c.seal((_record.__slice__(0, (5 : go.GoInt)) : go.Slice<go.GoUInt8>), _nonce, (_record.__slice__((5 : go.GoInt)) : go.Slice<go.GoUInt8>), (_record.__slice__(0, (5 : go.GoInt)) : go.Slice<go.GoUInt8>));
                } else {
                    var _additionalData = (((@:checkr _hc ?? throw "null pointer dereference")._scratchBuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__(...(((@:checkr _hc ?? throw "null pointer dereference")._seq.__slice__(0) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _additionalData = (_additionalData.__append__(...((_record.__slice__(0, (5 : go.GoInt)) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _record = _c.seal(_record, _nonce, _payload, _additionalData);
                };
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_cbcmodedott_cbcmode.__type__godot_internaldotcryptodottlsdotTls_t_cbcmodedotT_cbcMode)) {
                var _c:go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode = __type__ == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__.__underlying__() == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__ == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__.__underlying__().value;
                var _mac = go._internal.crypto.tls.Tls__tls10mac._tls10MAC((@:checkr _hc ?? throw "null pointer dereference")._mac, ((@:checkr _hc ?? throw "null pointer dereference")._scratchBuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), ((@:checkr _hc ?? throw "null pointer dereference")._seq.__slice__(0) : go.Slice<go.GoUInt8>), (_record.__slice__(0, (5 : go.GoInt)) : go.Slice<go.GoUInt8>), _payload, (null : go.Slice<go.GoUInt8>));
                var _blockSize = (_c.blockSize() : go.GoInt);
                var _plaintextLen = ((_payload.length) + (_mac.length) : go.GoInt);
                var _paddingLen = (_blockSize - (_plaintextLen % _blockSize : go.GoInt) : go.GoInt);
                {
                    var __tmp__ = go._internal.crypto.tls.Tls__sliceforappend._sliceForAppend(_record, (_plaintextLen + _paddingLen : go.GoInt));
                    _record = @:tmpset0 __tmp__._0;
                    _dst = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L541"
                _dst.__copyTo__(_payload);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L542"
                (_dst.__slice__((_payload.length)) : go.Slice<go.GoUInt8>).__copyTo__(_mac);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L543"
                {
                    var _i = (_plaintextLen : go.GoInt);
                    while ((_i < (_dst.length) : Bool)) {
                        _dst[(_i : go.GoInt)] = ((_paddingLen - (1 : go.GoInt) : go.GoInt) : go.GoUInt8);
                        _i++;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L546"
                if (((_explicitNonce.length) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L547"
                    _c.setIV(_explicitNonce);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L549"
                _c.cryptBlocks(_dst, _dst);
            } else {
                var _c:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L551"
                throw new go.AnyInterface(("unknown cipher type" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
        var _n = ((_record.length) - (5 : go.GoInt) : go.GoInt);
        _record[(3 : go.GoInt)] = ((_n >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        _record[(4 : go.GoInt)] = (_n : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L558"
        _hc._incSeq();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L560"
        return { _0 : _record, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _decrypt( _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn>, _record:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType; var _2 : go.Error; } {
        @:recv var _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn> = _hc;
        var _plaintext:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _typ = (_record[(0 : go.GoInt)] : go._internal.crypto.tls.Tls_t_recordtype.T_recordType);
        var _payload = (_record.__slice__((5 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L345"
        if ((((@:checkr _hc ?? throw "null pointer dereference")._version == (772 : go.GoUInt16)) && (_typ == (20 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L346"
            return { _0 : _payload, _1 : _typ, _2 : (null : go.Error) };
        };
        var _paddingGood = ((255 : go.GoUInt8) : go.GoUInt8);
        var _paddingLen = (0 : go.GoInt);
        var _explicitNonceLen = (_hc._explicitNonceLen() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L354"
        if (({
            final value = (@:checkr _hc ?? throw "null pointer dereference")._cipher;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L355"
            {
                final __type__ = (@:checkr _hc ?? throw "null pointer dereference")._cipher;
                if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_streamdotstream.__type__godot_internaldotcryptodotcipherdotCipher_streamdotStream)) {
                    var _c:go._internal.crypto.cipher.Cipher_stream.Stream = __type__ == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__.__underlying__() == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__ == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__.__underlying__().value;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L357"
                    _c.xORKeyStream(_payload, _payload);
                } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_aeaddott_aead.__type__godot_internaldotcryptodottlsdotTls_t_aeaddotT_aead)) {
                    var _c:go._internal.crypto.tls.Tls_t_aead.T_aead = __type__ == null ? (null : go._internal.crypto.tls.Tls_t_aead.T_aead) : __type__.__underlying__() == null ? (null : go._internal.crypto.tls.Tls_t_aead.T_aead) : __type__ == null ? (null : go._internal.crypto.tls.Tls_t_aead.T_aead) : __type__.__underlying__().value;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L359"
                    if (((_payload.length) < _explicitNonceLen : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L360"
                        return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (0 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), _2 : go.Go.asInterface((20 : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) };
                    };
                    var _nonce = (_payload.__slice__(0, _explicitNonceLen) : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L363"
                    if ((_nonce.length) == ((0 : go.GoInt))) {
                        _nonce = ((@:checkr _hc ?? throw "null pointer dereference")._seq.__slice__(0) : go.Slice<go.GoUInt8>);
                    };
                    _payload = (_payload.__slice__(_explicitNonceLen) : go.Slice<go.GoUInt8>);
                    var _additionalData:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L369"
                    if ((@:checkr _hc ?? throw "null pointer dereference")._version == ((772 : go.GoUInt16))) {
                        _additionalData = (_record.__slice__(0, (5 : go.GoInt)) : go.Slice<go.GoUInt8>);
                    } else {
                        _additionalData = (((@:checkr _hc ?? throw "null pointer dereference")._scratchBuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__(...(((@:checkr _hc ?? throw "null pointer dereference")._seq.__slice__(0) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        _additionalData = (_additionalData.__append__(...((_record.__slice__(0, (3 : go.GoInt)) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        var _n = ((_payload.length) - _c.overhead() : go.GoInt);
                        _additionalData = (_additionalData.__append__(((_n >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8), (_n : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    };
                    var _err:go.Error = (null : go.Error);
                    {
                        var __tmp__ = _c.open((_payload.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), _nonce, _payload, _additionalData);
                        _plaintext = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L380"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L381"
                        return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (0 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), _2 : go.Go.asInterface((20 : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) };
                    };
                } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_cbcmodedott_cbcmode.__type__godot_internaldotcryptodottlsdotTls_t_cbcmodedotT_cbcMode)) {
                    var _c:go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode = __type__ == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__.__underlying__() == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__ == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__.__underlying__().value;
                    var _blockSize = (_c.blockSize() : go.GoInt);
                    var _minPayload = (_explicitNonceLen + go._internal.crypto.tls.Tls__roundup._roundUp(((@:checkr _hc ?? throw "null pointer dereference")._mac.size() + (1 : go.GoInt) : go.GoInt), _blockSize) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L386"
                    if (((((_payload.length) % _blockSize : go.GoInt) != (0 : go.GoInt)) || ((_payload.length) < _minPayload : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L387"
                        return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (0 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), _2 : go.Go.asInterface((20 : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L390"
                    if ((_explicitNonceLen > (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L391"
                        _c.setIV((_payload.__slice__(0, _explicitNonceLen) : go.Slice<go.GoUInt8>));
                        _payload = (_payload.__slice__(_explicitNonceLen) : go.Slice<go.GoUInt8>);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L394"
                    _c.cryptBlocks(_payload, _payload);
                    {
                        var __tmp__ = go._internal.crypto.tls.Tls__extractpadding._extractPadding(_payload);
                        _paddingLen = @:tmpset0 __tmp__._0;
                        _paddingGood = @:tmpset0 __tmp__._1;
                    };
                } else {
                    var _c:go.AnyInterface = __type__?.__underlying__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L404"
                    throw new go.AnyInterface(("unknown cipher type" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L407"
            if ((@:checkr _hc ?? throw "null pointer dereference")._version == ((772 : go.GoUInt16))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L408"
                if (_typ != ((23 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L409"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (0 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), _2 : go.Go.asInterface((10 : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L411"
                if (((_plaintext.length) > (16385 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L412"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (0 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), _2 : go.Go.asInterface((22 : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L415"
                {
                    var _i = ((_plaintext.length) - (1 : go.GoInt) : go.GoInt);
                    while ((_i >= (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L416"
                        if (_plaintext[(_i : go.GoInt)] != ((0 : go.GoUInt8))) {
                            _typ = (_plaintext[(_i : go.GoInt)] : go._internal.crypto.tls.Tls_t_recordtype.T_recordType);
                            _plaintext = (_plaintext.__slice__(0, _i) : go.Slice<go.GoUInt8>);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L419"
                            break;
                        };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L421"
                        if (_i == ((0 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L422"
                            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (0 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), _2 : go.Go.asInterface((10 : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) };
                        };
                        _i--;
                    };
                };
            };
        } else {
            _plaintext = _payload;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L430"
        if ((@:checkr _hc ?? throw "null pointer dereference")._mac != null) {
            var _macSize = ((@:checkr _hc ?? throw "null pointer dereference")._mac.size() : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L432"
            if (((_payload.length) < _macSize : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L433"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (0 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), _2 : go.Go.asInterface((20 : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) };
            };
            var _n = (((_payload.length) - _macSize : go.GoInt) - _paddingLen : go.GoInt);
            _n = go._internal.crypto.subtle.Subtle_constanttimeselect.constantTimeSelect((((_n : go.GoUInt32) >> (31i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt), (0 : go.GoInt), _n);
            _record[(3 : go.GoInt)] = ((_n >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
            _record[(4 : go.GoInt)] = (_n : go.GoUInt8);
            var _remoteMAC = (_payload.__slice__(_n, (_n + _macSize : go.GoInt)) : go.Slice<go.GoUInt8>);
            var _localMAC = go._internal.crypto.tls.Tls__tls10mac._tls10MAC((@:checkr _hc ?? throw "null pointer dereference")._mac, ((@:checkr _hc ?? throw "null pointer dereference")._scratchBuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), ((@:checkr _hc ?? throw "null pointer dereference")._seq.__slice__(0) : go.Slice<go.GoUInt8>), (_record.__slice__(0, (5 : go.GoInt)) : go.Slice<go.GoUInt8>), (_payload.__slice__(0, _n) : go.Slice<go.GoUInt8>), (_payload.__slice__((_n + _macSize : go.GoInt)) : go.Slice<go.GoUInt8>));
            var _macAndPaddingGood = (go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_localMAC, _remoteMAC) & (_paddingGood : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L451"
            if (_macAndPaddingGood != ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L452"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (0 : go._internal.crypto.tls.Tls_t_recordtype.T_recordType), _2 : go.Go.asInterface((20 : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert) };
            };
            _plaintext = (_payload.__slice__(0, _n) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L458"
        _hc._incSeq();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L459"
        return { _0 : _plaintext, _1 : _typ, _2 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _explicitNonceLen( _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn>):go.GoInt {
        @:recv var _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn> = _hc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L256"
        if (({
            final value = (@:checkr _hc ?? throw "null pointer dereference")._cipher;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L257"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L260"
        {
            final __type__ = (@:checkr _hc ?? throw "null pointer dereference")._cipher;
            if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_streamdotstream.__type__godot_internaldotcryptodotcipherdotCipher_streamdotStream)) {
                var _c:go._internal.crypto.cipher.Cipher_stream.Stream = __type__ == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__.__underlying__() == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__ == null ? (null : go._internal.crypto.cipher.Cipher_stream.Stream) : __type__.__underlying__().value;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L262"
                return (0 : go.GoInt);
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_aeaddott_aead.__type__godot_internaldotcryptodottlsdotTls_t_aeaddotT_aead)) {
                var _c:go._internal.crypto.tls.Tls_t_aead.T_aead = __type__ == null ? (null : go._internal.crypto.tls.Tls_t_aead.T_aead) : __type__.__underlying__() == null ? (null : go._internal.crypto.tls.Tls_t_aead.T_aead) : __type__ == null ? (null : go._internal.crypto.tls.Tls_t_aead.T_aead) : __type__.__underlying__().value;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L264"
                return _c._explicitNonceLen();
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_cbcmodedott_cbcmode.__type__godot_internaldotcryptodottlsdotTls_t_cbcmodedotT_cbcMode)) {
                var _c:go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode = __type__ == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__.__underlying__() == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__ == null ? (null : go._internal.crypto.tls.Tls_t_cbcmode.T_cbcMode) : __type__.__underlying__().value;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L267"
                if (((@:checkr _hc ?? throw "null pointer dereference")._version >= (770 : go.GoUInt16) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L268"
                    return _c.blockSize();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L270"
                return (0 : go.GoInt);
            } else {
                var _c:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L272"
                throw new go.AnyInterface(("unknown cipher type" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
    }
    @:keep
    @:tdfield
    static public function _incSeq( _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn>):Void {
        @:recv var _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn> = _hc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L239"
        {
            var _i = (7 : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L240"
                (@:checkr _hc ?? throw "null pointer dereference")._seq[(_i : go.GoInt)]++;
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L241"
                if ((@:checkr _hc ?? throw "null pointer dereference")._seq[(_i : go.GoInt)] != ((0 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L242"
                    return;
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L249"
        throw new go.AnyInterface(("TLS: sequence number wraparound" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function _setTrafficSecret( _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn>, _suite:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuitetls13.T_cipherSuiteTLS13>, _level:go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel, _secret:go.Slice<go.GoUInt8>):Void {
        @:recv var _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn> = _hc;
        (@:checkr _hc ?? throw "null pointer dereference")._trafficSecret = _secret;
        (@:checkr _hc ?? throw "null pointer dereference")._level = _level;
        var __tmp__ = _suite._trafficKey(_secret), _key:go.Slice<go.GoUInt8> = __tmp__._0, _iv:go.Slice<go.GoUInt8> = __tmp__._1;
        (@:checkr _hc ?? throw "null pointer dereference")._cipher = ({
            final __t__ = (@:checkr _suite ?? throw "null pointer dereference")._aead(_key, _iv);
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_aeaddott_aead.__type__godot_internaldotcryptodottlsdotTls_t_aeaddotT_aead)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L232"
        for (_i => _ in (@:checkr _hc ?? throw "null pointer dereference")._seq.__copy__()) {
            (@:checkr _hc ?? throw "null pointer dereference")._seq[(_i : go.GoInt)] = (0 : go.GoUInt8);
        };
    }
    @:keep
    @:tdfield
    static public function _changeCipherSpec( _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn>):go.Error {
        @:recv var _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn> = _hc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L214"
        if ((({
            final value = (@:checkr _hc ?? throw "null pointer dereference")._nextCipher;
            (value == null || (value : Dynamic).__nil__);
        }) || ((@:checkr _hc ?? throw "null pointer dereference")._version == (772 : go.GoUInt16)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L215"
            return go.Go.asInterface((80 : go._internal.crypto.tls.Tls_t_alert.T_alert), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_alertdott_alert.__type__godot_internaldotcryptodottlsdotTls_t_alertdotT_alert);
        };
        (@:checkr _hc ?? throw "null pointer dereference")._cipher = (@:checkr _hc ?? throw "null pointer dereference")._nextCipher;
        (@:checkr _hc ?? throw "null pointer dereference")._mac = (@:checkr _hc ?? throw "null pointer dereference")._nextMac;
        (@:checkr _hc ?? throw "null pointer dereference")._nextCipher = (null : go.AnyInterface);
        (@:checkr _hc ?? throw "null pointer dereference")._nextMac = (null : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L221"
        for (_i => _ in (@:checkr _hc ?? throw "null pointer dereference")._seq.__copy__()) {
            (@:checkr _hc ?? throw "null pointer dereference")._seq[(_i : go.GoInt)] = (0 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L224"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _prepareCipherSpec( _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn>, _version:go.GoUInt16, _cipher:go.AnyInterface, _mac:go._internal.hash.Hash_hash.Hash):Void {
        @:recv var _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn> = _hc;
        (@:checkr _hc ?? throw "null pointer dereference")._version = _version;
        (@:checkr _hc ?? throw "null pointer dereference")._nextCipher = _cipher;
        (@:checkr _hc ?? throw "null pointer dereference")._nextMac = _mac;
    }
    @:keep
    @:tdfield
    static public function _setErrorLocked( _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn>, _err:go.Error):go.Error {
        @:recv var _hc:go.Ref<go._internal.crypto.tls.Tls_t_halfconn.T_halfConn> = _hc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L195"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_errordoterror.__type__godot_internaldotnetdotNet_errordotError) : go._internal.net.Net_error.Error), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.net.Net_error.Error), _1 : false };
            }, _e = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                (@:checkr _hc ?? throw "null pointer dereference")._err = go.Go.asInterface((go.Go.setRef(({ _err : _e } : go._internal.crypto.tls.Tls_t_permanenterror.T_permanentError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_permanenterrordott_permanenterror.__type__godot_internaldotcryptodottlsdotTls_t_permanenterrordotT_permanentError })) : go.Ref<go._internal.crypto.tls.Tls_t_permanenterror.T_permanentError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_permanenterrordott_permanenterror.__type__godot_internaldotcryptodottlsdotTls_t_permanenterrordotT_permanentError }));
            } else {
                (@:checkr _hc ?? throw "null pointer dereference")._err = _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L200"
        return (@:checkr _hc ?? throw "null pointer dereference")._err;
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _unlockSlow( __self__:go._internal.crypto.tls.Tls_t_halfconn.T_halfConn, _0:go.GoInt32):Void return @:_5 __self__._unlockSlow(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function _lockSlow( __self__:go._internal.crypto.tls.Tls_t_halfconn.T_halfConn):Void return @:_5 __self__._lockSlow();
    @:embedded
    @:embeddededffieldsffun
    public static function unlock( __self__:go._internal.crypto.tls.Tls_t_halfconn.T_halfConn):Void return @:_5 __self__.unlock();
    @:embedded
    @:embeddededffieldsffun
    public static function tryLock( __self__:go._internal.crypto.tls.Tls_t_halfconn.T_halfConn):Bool return @:_5 __self__.tryLock();
    @:embedded
    @:embeddededffieldsffun
    public static function lock( __self__:go._internal.crypto.tls.Tls_t_halfconn.T_halfConn):Void return @:_5 __self__.lock();
}
