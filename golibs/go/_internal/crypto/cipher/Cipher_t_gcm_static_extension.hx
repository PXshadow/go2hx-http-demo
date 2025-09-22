package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep @:allow(go._internal.crypto.cipher.Cipher.T_gcm_asInterface) class T_gcm_static_extension {
    @:keep
    @:tdfield
    static public function _auth( _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm>, _out:go.Slice<go.GoUInt8>, _ciphertext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>, _tagMask:go.Ref<go.GoArray<go.GoUInt8>>):Void {
        @:recv var _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm> = _g;
        var _y:go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement = ({} : go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L415"
        _g._update((go.Go.setRef(_y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmfieldelementdott_gcmfieldelement.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmfieldelementdotT_gcmFieldElement })) : go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>), _additionalData);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L416"
        _g._update((go.Go.setRef(_y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmfieldelementdott_gcmfieldelement.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmfieldelementdotT_gcmFieldElement })) : go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>), _ciphertext);
        _y._low = (_y._low ^ (((_additionalData.length : go.GoUInt64) * (8i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _y._high = (_y._high ^ (((_ciphertext.length : go.GoUInt64) * (8i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L421"
        _g._mul((go.Go.setRef(_y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmfieldelementdott_gcmfieldelement.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmfieldelementdotT_gcmFieldElement })) : go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L423"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64(_out, _y._low);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L424"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_out.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>), _y._high);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L426"
        go._internal.crypto.subtle.Subtle_xorbytes.xORBytes(_out, _out, (_tagMask.__slice__(0) : go.Slice<go.GoUInt8>));
    }
    @:keep
    @:tdfield
    static public function _deriveCounter( _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm>, _counter:go.Ref<go.GoArray<go.GoUInt8>>, _nonce:go.Slice<go.GoUInt8>):Void {
        @:recv var _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm> = _g;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L398"
        if ((_nonce.length) == ((12 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L399"
            (_counter.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_nonce);
            _counter[(15 : go.GoInt)] = (1 : go.GoUInt8);
        } else {
            var _y:go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement = ({} : go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L403"
            _g._update((go.Go.setRef(_y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmfieldelementdott_gcmfieldelement.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmfieldelementdotT_gcmFieldElement })) : go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>), _nonce);
            _y._high = (_y._high ^ (((_nonce.length : go.GoUInt64) * (8i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L405"
            _g._mul((go.Go.setRef(_y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmfieldelementdott_gcmfieldelement.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmfieldelementdotT_gcmFieldElement })) : go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L406"
            go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_counter.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>), _y._low);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L407"
            go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64((_counter.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>), _y._high);
        };
    }
    @:keep
    @:tdfield
    static public function _counterCrypt( _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm>, _out:go.Slice<go.GoUInt8>, _in:go.Slice<go.GoUInt8>, _counter:go.Ref<go.GoArray<go.GoUInt8>>):Void {
        @:recv var _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm> = _g;
        var _mask:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L372"
        while (((_in.length) >= (16 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L373"
            (@:checkr _g ?? throw "null pointer dereference")._cipher.encrypt((_mask.__slice__(0) : go.Slice<go.GoUInt8>), (_counter.__slice__(0) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L374"
            go._internal.crypto.cipher.Cipher__gcminc32._gcmInc32(_counter);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L376"
            go._internal.crypto.subtle.Subtle_xorbytes.xORBytes(_out, _in, (_mask.__slice__(0) : go.Slice<go.GoUInt8>));
            _out = (_out.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>);
            _in = (_in.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L381"
        if (((_in.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L382"
            (@:checkr _g ?? throw "null pointer dereference")._cipher.encrypt((_mask.__slice__(0) : go.Slice<go.GoUInt8>), (_counter.__slice__(0) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L383"
            go._internal.crypto.cipher.Cipher__gcminc32._gcmInc32(_counter);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L384"
            go._internal.crypto.subtle.Subtle_xorbytes.xORBytes(_out, _in, (_mask.__slice__(0) : go.Slice<go.GoUInt8>));
        };
    }
    @:keep
    @:tdfield
    static public function _update( _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm>, _y:go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>, _data:go.Slice<go.GoUInt8>):Void {
        @:recv var _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm> = _g;
        var _fullBlocks = ((((_data.length) >> (4i64 : go.GoUInt64) : go.GoInt)) << (4i64 : go.GoUInt64) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L337"
        _g._updateBlocks(_y, (_data.__slice__(0, _fullBlocks) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L339"
        if ((_data.length) != (_fullBlocks)) {
            var _partialBlock:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L341"
            (_partialBlock.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__((_data.__slice__(_fullBlocks) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L342"
            _g._updateBlocks(_y, (_partialBlock.__slice__(0) : go.Slice<go.GoUInt8>));
        };
    }
    @:keep
    @:tdfield
    static public function _updateBlocks( _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm>, _y:go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>, _blocks:go.Slice<go.GoUInt8>):Void {
        @:recv var _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm> = _g;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L325"
        while (((_blocks.length) > (0 : go.GoInt) : Bool)) {
            (@:checkr _y ?? throw "null pointer dereference")._low = ((@:checkr _y ?? throw "null pointer dereference")._low ^ (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint64(_blocks)) : go.GoUInt64);
            (@:checkr _y ?? throw "null pointer dereference")._high = ((@:checkr _y ?? throw "null pointer dereference")._high ^ (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint64((_blocks.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>))) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L328"
            _g._mul(_y);
            _blocks = (_blocks.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
    }
    @:keep
    @:tdfield
    static public function _mul( _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm>, _y:go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>):Void {
        @:recv var _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm> = _g;
        var _z:go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement = ({} : go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L293"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (2 : go.GoInt) : Bool)) {
                var _word = ((@:checkr _y ?? throw "null pointer dereference")._high : go.GoUInt64);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L295"
                if (_i == ((1 : go.GoInt))) {
                    _word = (@:checkr _y ?? throw "null pointer dereference")._low;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L301"
                {
                    var _j = (0 : go.GoInt);
                    while ((_j < (64 : go.GoInt) : Bool)) {
                        var _msw = (_z._high & (15i64 : go.GoUInt64) : go.GoUInt64);
_z._high = (_z._high >> ((4i64 : go.GoUInt64)) : go.GoUInt64);
_z._high = (_z._high | ((_z._low << (60i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
_z._low = (_z._low >> ((4i64 : go.GoUInt64)) : go.GoUInt64);
_z._low = (_z._low ^ (((go._internal.crypto.cipher.Cipher__gcmreductiontable._gcmReductionTable[(_msw : go.GoInt)] : go.GoUInt64) << (48i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
var _t = (go.Go.setRef((@:checkr _g ?? throw "null pointer dereference")._productTable[((_word & (15i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmfieldelementdott_gcmfieldelement.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmfieldelementdotT_gcmFieldElement })) : go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>);
_z._low = (_z._low ^ ((@:checkr _t ?? throw "null pointer dereference")._low) : go.GoUInt64);
_z._high = (_z._high ^ ((@:checkr _t ?? throw "null pointer dereference")._high) : go.GoUInt64);
_word = (_word >> ((4i64 : go.GoUInt64)) : go.GoUInt64);
                        _j = (_j + ((4 : go.GoInt)) : go.GoInt);
                    };
                };
                _i++;
            };
        };
        {
            var __tmp__ = _z?.__copy__();
            var x = (_y : go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement);
            x._low = __tmp__?._low;
            x._high = __tmp__?._high;
        };
    }
    @:keep
    @:tdfield
    static public function open( _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm>, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _ciphertext:go.Slice<go.GoUInt8>, _data:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm> = _g;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L199"
        if ((_nonce.length) != ((@:checkr _g ?? throw "null pointer dereference")._nonceSize)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L200"
            throw new go.AnyInterface(("crypto/cipher: incorrect nonce length given to GCM" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L204"
        if (((@:checkr _g ?? throw "null pointer dereference")._tagSize < (12 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L205"
            throw new go.AnyInterface(("crypto/cipher: incorrect GCM tag size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L208"
        if (((_ciphertext.length) < (@:checkr _g ?? throw "null pointer dereference")._tagSize : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L209"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.cipher.Cipher__erropen._errOpen };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L211"
        if (((_ciphertext.length : go.GoUInt64) > (((4294967294i64 : go.GoUInt64) * ((@:checkr _g ?? throw "null pointer dereference")._cipher.blockSize() : go.GoUInt64) : go.GoUInt64) + ((@:checkr _g ?? throw "null pointer dereference")._tagSize : go.GoUInt64) : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L212"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.cipher.Cipher__erropen._errOpen };
        };
        var _tag = (_ciphertext.__slice__(((_ciphertext.length) - (@:checkr _g ?? throw "null pointer dereference")._tagSize : go.GoInt)) : go.Slice<go.GoUInt8>);
        _ciphertext = (_ciphertext.__slice__(0, ((_ciphertext.length) - (@:checkr _g ?? throw "null pointer dereference")._tagSize : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _counter:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__(), _tagMask:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L219"
        _g._deriveCounter((go.Go.setRef(_counter, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) })) : go.Ref<go.GoArray<go.GoUInt8>>), _nonce);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L221"
        (@:checkr _g ?? throw "null pointer dereference")._cipher.encrypt((_tagMask.__slice__(0) : go.Slice<go.GoUInt8>), (_counter.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L222"
        go._internal.crypto.cipher.Cipher__gcminc32._gcmInc32((go.Go.setRef(_counter, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        var _expectedTag:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L225"
        _g._auth((_expectedTag.__slice__(0) : go.Slice<go.GoUInt8>), _ciphertext, _data, (go.Go.setRef(_tagMask, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        var __tmp__ = go._internal.crypto.cipher.Cipher__sliceforappend._sliceForAppend(_dst, (_ciphertext.length)), _ret:go.Slice<go.GoUInt8> = __tmp__._0, _out:go.Slice<go.GoUInt8> = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L228"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap(_out, _ciphertext)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L229"
            throw new go.AnyInterface(("crypto/cipher: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L232"
        if (go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare((_expectedTag.__slice__(0, (@:checkr _g ?? throw "null pointer dereference")._tagSize) : go.Slice<go.GoUInt8>), _tag) != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L237"
            if (_out != null) for (_i => _ in _out) {
                _out[(_i : go.GoInt)] = (0 : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L240"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.cipher.Cipher__erropen._errOpen };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L243"
        _g._counterCrypt(_out, _ciphertext, (go.Go.setRef(_counter, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L245"
        return { _0 : _ret, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function seal( _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm>, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _plaintext:go.Slice<go.GoUInt8>, _data:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm> = _g;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L169"
        if ((_nonce.length) != ((@:checkr _g ?? throw "null pointer dereference")._nonceSize)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L170"
            throw new go.AnyInterface(("crypto/cipher: incorrect nonce length given to GCM" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L172"
        if (((_plaintext.length : go.GoUInt64) > ((4294967294i64 : go.GoUInt64) * ((@:checkr _g ?? throw "null pointer dereference")._cipher.blockSize() : go.GoUInt64) : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L173"
            throw new go.AnyInterface(("crypto/cipher: message too large for GCM" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var __tmp__ = go._internal.crypto.cipher.Cipher__sliceforappend._sliceForAppend(_dst, ((_plaintext.length) + (@:checkr _g ?? throw "null pointer dereference")._tagSize : go.GoInt)), _ret:go.Slice<go.GoUInt8> = __tmp__._0, _out:go.Slice<go.GoUInt8> = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L177"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap(_out, _plaintext)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L178"
            throw new go.AnyInterface(("crypto/cipher: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _counter:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__(), _tagMask:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L182"
        _g._deriveCounter((go.Go.setRef(_counter, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) })) : go.Ref<go.GoArray<go.GoUInt8>>), _nonce);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L184"
        (@:checkr _g ?? throw "null pointer dereference")._cipher.encrypt((_tagMask.__slice__(0) : go.Slice<go.GoUInt8>), (_counter.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L185"
        go._internal.crypto.cipher.Cipher__gcminc32._gcmInc32((go.Go.setRef(_counter, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L187"
        _g._counterCrypt(_out, _plaintext, (go.Go.setRef(_counter, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        var _tag:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L190"
        _g._auth((_tag.__slice__(0) : go.Slice<go.GoUInt8>), (_out.__slice__(0, (_plaintext.length)) : go.Slice<go.GoUInt8>), _data, (go.Go.setRef(_tagMask, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L191"
        (_out.__slice__((_plaintext.length)) : go.Slice<go.GoUInt8>).__copyTo__((_tag.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L193"
        return _ret;
    }
    @:keep
    @:tdfield
    static public function overhead( _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm>):go.GoInt {
        @:recv var _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm> = _g;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L165"
        return (@:checkr _g ?? throw "null pointer dereference")._tagSize;
    }
    @:keep
    @:tdfield
    static public function nonceSize( _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm>):go.GoInt {
        @:recv var _g:go.Ref<go._internal.crypto.cipher.Cipher_t_gcm.T_gcm> = _g;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L161"
        return (@:checkr _g ?? throw "null pointer dereference")._nonceSize;
    }
}
