package go._internal.crypto.rsa;
import go._internal.errors.Errors;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.crypto.internal.boring.bbig.Bbig;
import go._internal.crypto.internal.bigmod.Bigmod;
import go._internal.math.Math;
import go._internal.crypto.rand.Rand;
function _decryptOAEP(_hash:go._internal.hash.Hash_hash.Hash, _mgfHash:go._internal.hash.Hash_hash.Hash, _random:go._internal.io.Io_reader.Reader, _priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _ciphertext:go.Slice<go.GoUInt8>, _label:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L713"
        {
            var _err = (go._internal.crypto.rsa.Rsa__checkpub._checkPub((go.Go.setRef((@:checkr _priv ?? throw "null pointer dereference").publicKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>)) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L714"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
        };
        var _k = (_priv.size() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L717"
        if ((((_ciphertext.length) > _k : Bool) || (_k < ((_hash.size() * (2 : go.GoInt) : go.GoInt) + (2 : go.GoInt) : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L719"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errdecryption.errDecryption };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L722"
        if (false) {
            var __tmp__ = go._internal.crypto.rsa.Rsa__boringprivatekey._boringPrivateKey(_priv), _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L724"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L725"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            var __tmp__ = go._internal.crypto.internal.boring.Boring_decryptrsaoaep.decryptRSAOAEP(_hash, _mgfHash, _bkey, _ciphertext, _label), _out:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L728"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L729"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errdecryption.errDecryption };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L731"
            return { _0 : _out, _1 : (null : go.Error) };
        };
        var __tmp__ = go._internal.crypto.rsa.Rsa__decrypt._decrypt(_priv, _ciphertext, false), _em:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L735"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L736"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L739"
        _hash.write(_label);
        var _lHash = _hash.sum((null : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L741"
        _hash.reset();
        var _firstByteIsZero = (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_em[(0 : go.GoInt)], (0 : go.GoUInt8)) : go.GoInt);
        var _seed = (_em.__slice__((1 : go.GoInt), (_hash.size() + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _db = (_em.__slice__((_hash.size() + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L748"
        go._internal.crypto.rsa.Rsa__mgf1xor._mgf1XOR(_seed, _mgfHash, _db);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L749"
        go._internal.crypto.rsa.Rsa__mgf1xor._mgf1XOR(_db, _mgfHash, _seed);
        var _lHash2 = (_db.__slice__((0 : go.GoInt), _hash.size()) : go.Slice<go.GoUInt8>);
        var _lHash2Good = (go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_lHash, _lHash2) : go.GoInt);
        var _lookingForIndex:go.GoInt = (0 : go.GoInt), _index:go.GoInt = (0 : go.GoInt), _invalid:go.GoInt = (0 : go.GoInt);
        _lookingForIndex = (1 : go.GoInt);
        var _rest = (_db.__slice__(_hash.size()) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L768"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_rest.length) : Bool)) {
                var _equals0 = (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_rest[(_i : go.GoInt)], (0 : go.GoUInt8)) : go.GoInt);
var _equals1 = (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_rest[(_i : go.GoInt)], (1 : go.GoUInt8)) : go.GoInt);
_index = go._internal.crypto.subtle.Subtle_constanttimeselect.constantTimeSelect((_lookingForIndex & _equals1 : go.GoInt), _i, _index);
_lookingForIndex = go._internal.crypto.subtle.Subtle_constanttimeselect.constantTimeSelect(_equals1, (0 : go.GoInt), _lookingForIndex);
_invalid = go._internal.crypto.subtle.Subtle_constanttimeselect.constantTimeSelect((_lookingForIndex & ((_equals0 ^ (-1i64 : go.GoInt32) : go.GoInt)) : go.GoInt), (1 : go.GoInt), _invalid);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L776"
        if ((((_firstByteIsZero & _lHash2Good : go.GoInt) & ((_invalid ^ (-1i64 : go.GoInt32) : go.GoInt)) : go.GoInt) & ((_lookingForIndex ^ (-1i64 : go.GoInt32) : go.GoInt)) : go.GoInt) != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L777"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errdecryption.errDecryption };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L780"
        return { _0 : (_rest.__slice__((_index + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
